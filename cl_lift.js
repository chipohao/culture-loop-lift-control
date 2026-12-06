// cl_lift.js：Culture Loop 吊件控制（node.script 用）
//
// 吊件控制包 v2（主控 v1.15，2026-12-06）：對接穀米韌體 0.3.1（協議 proto 2），依《機械胃升降裝置 Max/MSP 整合指南 v2》（2026-12-04）。
//   TCP 埠 5000、一行一筆 JSON；每 0.5 秒 status（兼心跳，v2 起不必 ping）；goto 最短間隔 2 秒、差不到 20 mm 不送。
//   深度 0 是最頂端（上限位開關），往下為正；可用範圍 5 mm 到 status 的 travel_max_mm（現場設定）。沒讀到 travel_max_mm 前不送 goto。
//   只在 已連線、state 是 READY 或 MOVING、homed 為 true 時送 goto；其他時候目標先留著（pending），可以走了再送。
//   error（這筆指令沒被接受）原文留到下一次成功的 goto；fault（裝置出問題、已停下）照 status 更新。兩者分開輸出。
//   不自動 reset：reset 只在 state 是 FAULT 時送，而且要 5 秒內按兩次。
// 另外：
//   記住 rpm／acc／目標深度（面板改數字就好）、量速度並算出 k（每 1 rpm 幾 mm/s，預設 0.0393）、寫紀錄檔（紀錄/ 資料夾）。
//   自動模式（走法 C，2026-12-06 定案）：每「間隔」秒（預設 180）取一次主控指揮送來的破碎度（cl_conductor.js 的 state.eff，經 r cl_lift_eff 送進來），
//     破碎度越高吊件越高（深度越小）；範圍是行程上限的 5% 到 95%，步伐 10% 到 25%，保留原本的隨機小步、拉回、碰邊折返（見 autoStep）。
//     速度兩種（speedmode）：0＝填滿間隔慢慢走（依距離算 rpm）；1＝固定 rpm（預設 100）走完就停，等下一步。上一段還在走就等它走完。
//     假數據（fake 1）只是測試選項，預設關。沒收到破碎度（例如單獨開這個視窗）時用滑桿的值。
//   開閉館（hours 0／1，主控的 cl_hours.js 送來）：閉館不論自動模式有沒有開都送 stop，失敗每 2 秒重試、最多 60 秒，確認 moving:false 才算停下；
//     停在原處。開館時若自動模式是閉館停掉的就重新打開，等機台回零、READY 才走第一步。
//   連線半斷偵測：連上之後 5 秒沒收到機台任何回應就斷開重連；連線 10 秒還沒連上也重來。連上幾秒就被斷、連續發生時，提示可能有另一個程式連著 5000。
//   連線位址、IP 欄與 k 存進 吊件設定.json（和這支 js 同一個資料夾；每台電腦各一份，不進 git，同步到 Mac mini 與隨身碟時排除），重開記得。
//     連本機模擬機台（mock）不存。自動模式開關不存：Max 重開後要人按。
// 只用 Node 內建模組，不必 npm install。

const maxAPI = require("max-api");
const net = require("net");
const fs = require("fs");
const path = require("path");

const KEY = { cmd: "cmd", depth: "depth_mm", rpm: "rpm", acc: "acc" };
const PROTO = 2;                     // 這版程式對應的協議版本（韌體 0.3.1）
const MIN_GOTO_MS = 2000;            // goto 最短間隔（穀米建議）
const DEADBAND_MM = 20;              // 差不到這麼多就不送（穀米建議）
const DEPTH_MIN = 5;                 // 深度下限；上限是 status 的 travel_max_mm
const RPM_MIN = 1, RPM_MAX = 600;    // 韌體接受的 rpm
const ACC_MAX = 255;
const K_DEFAULT = 0.0393;            // 每 1 rpm 幾 mm/s（指南：300 rpm 約 11.8 mm/s）
const MOCK = { host: "127.0.0.1", port: 5050 }; // 本機模擬機台（吊件模擬/模擬機台網頁.py）
const STALE_MS = 5000;               // 連上之後多久沒收到任何回應就當成半斷、重連
const CONNECT_MS = 10000;            // 連線多久還沒連上就放棄這一次、重來
const KICK_MS = 5000;                // 連上不到這麼久就被機台斷掉，算「被踢」一次
const STOP_RETRY_MS = 2000, STOP_GIVEUP_MS = 60000;   // 閉館的 stop：每 2 秒重試，最多 60 秒
const EFF_FRESH_MS = 60000;          // 破碎度多久沒更新就當成沒收到（指揮每 10 秒送一次）
const RESET_CONFIRM_MS = 5000;       // reset 要在這段時間內按第二次
const SETTINGS = path.join(__dirname, "吊件設定.json");   // 每台電腦各一份

const cfg = {
  host: "stomach.local", port: 5000, ip: "192.168.1.100",
  rpm: 300, acc: 150, target: 500,
  interval: 180, pausemin: 10, pausemax: 30,   // 填滿模式：每段走完到下一個目標之間，大約停這麼久（秒，隨機）
  bandlo: 5, bandhi: 95,     // 範圍：行程上限 travel_max_mm 的百分比
  steplo: 10, stephi: 25,    // 步伐：行程上限的百分比
  speedmode: 0,              // 0＝填滿間隔慢慢走；1＝固定 rpm 走完就停
  fixrpm: 100,               // 固定 rpm 模式的轉速
  vmin: 0.4, vmax: 10,       // 填滿模式的速度範圍 mm/s（vmin 0.4 約 10 rpm：不會把最小步伐撐大，見 autoStep）
  rpmmax: 300,               // 填滿模式算出來的 rpm 不超過這個
  k: K_DEFAULT,
  data: 0.5,     // 資料 0 到 1（滑桿；收到破碎度時跟著顯示）
  fake: 0,       // 1＝測試用：每段自己產生一個假數據（慢慢亂走）；0＝用破碎度（沒收到就用滑桿）
  flip: 0,       // 0＝破碎度越高吊件越高（資料 1 在最頂端的那一側）；1＝反過來（備用）
  statekey: "state", poskey: "pos_mm",
};

// ------------------------------------------------------------------ 每台電腦各一份的設定：連線位址、IP 欄、k
let saved = {};
try { saved = JSON.parse(fs.readFileSync(SETTINGS, "utf8")) || {}; } catch (e) { saved = {}; }
if (typeof saved.host === "string" && saved.host) { cfg.host = saved.host; cfg.port = Number(saved.port) || 5000; }
if (typeof saved.ip === "string" && /^\d+\.\d+\.\d+\.\d+$/.test(saved.ip)) cfg.ip = saved.ip;
if (Number(saved.k) > 0) cfg.k = Number(saved.k);
const startAt = Date.now();
function saveSettings(why) {
  if (cfg.host === MOCK.host && cfg.port === MOCK.port) return;   // 本機模擬機台只是測試，不存
  const s = { host: cfg.host, port: cfg.port, ip: cfg.ip, k: cfg.k, saved: new Date().toLocaleString("sv-SE"), why };
  try { fs.writeFileSync(SETTINGS, JSON.stringify(s, null, 1) + "\n"); } catch (e) { maxAPI.post("lift: 存設定失敗 " + e.message); }
}

// ------------------------------------------------------------------ 輸出
// 送給 Max 前，有空白的字串拆成幾個字、像數字的字轉成數字：Max 才不會在畫面上加引號
function atoms(a) { return a.flatMap((v) => typeof v === "string" ? v.split(/\s+/).filter(Boolean).map((w) => /^-?\d+(\.\d+)?$/.test(w) ? Number(w) : w) : [v]); }
function out(name, ...a) { maxAPI.outlet(name, ...atoms(a)).catch(() => {}); }
function words(s) { return String(s).split(/\s+/).filter(Boolean); }
function clean(s) { return String(s).replace(/[{}"]/g, "").replace(/,/g, " ").replace(/:/g, "="); }   // 只用在「最近回應」那一格
function hhmmss() { return new Date().toLocaleTimeString("sv-SE"); }
let lastNote = "";
function note(s) {
  if (s === lastNote) return;
  lastNote = s; out("note", ...words(s)); maxAPI.post("lift: " + s); log("note", s);
}

// ------------------------------------------------------------------ 紀錄檔
const LOGDIR = path.join(__dirname, "紀錄");
let logFile = null;
function stamp() {
  const d = new Date(), z = (n) => String(n).padStart(2, "0");
  return `${d.getFullYear()}${z(d.getMonth() + 1)}${z(d.getDate())}_${z(d.getHours())}${z(d.getMinutes())}${z(d.getSeconds())}`;
}
function csv(v) { const s = v === null || v === undefined ? "" : String(v); return /[",\n]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s; }
function log(event, detail) {
  try {
    if (!logFile) {
      fs.mkdirSync(LOGDIR, { recursive: true });
      logFile = path.join(LOGDIR, `lift_${stamp()}.csv`);
      fs.writeFileSync(logFile, "time,event,state,pos_mm,last_target_mm,last_rpm,detail\n");
      out("logfile", "紀錄/" + path.basename(logFile));
    }
    const t = new Date().toLocaleString("sv-SE");
    fs.appendFileSync(logFile, [t, event, st.state, pos, lastTarget, lastRpm || "", detail].map(csv).join(",") + "\n");
  } catch (e) { maxAPI.post("lift: 寫紀錄失敗 " + e.message); }
}

// ------------------------------------------------------------------ 機台狀態（從 status 讀）
// state、homed：斷線時清掉；travel：換連別台時清掉（重連後第一筆 status 會再帶回來）
const st = { state: null, homed: null, mode: null, travel: null, target: null, moving: null, proto: null, fw: null, fault: "" };
let pos = null;

// ------------------------------------------------------------------ 連線
let sock = null, buf = "", connected = false, lastRx = 0, connectAt = 0, connectedAt = 0, selfClose = false, kicks = 0;
let sentQ = [];   // 送出但還沒收到回應的指令名稱：機台一筆指令回一行，照順序對上（用來知道哪一行是 goto 的回應）
function where() { return (cfg.host === MOCK.host ? "本機模擬機台 " : "") + cfg.host + ":" + cfg.port; }
function connect() {
  buf = ""; sentQ = []; connectAt = Date.now(); selfClose = false;
  out("host", where());
  sock = net.createConnection({ host: cfg.host, port: cfg.port });
  sock.setEncoding("utf8");
  sock.on("connect", () => {
    connected = true; lastRx = connectedAt = Date.now(); out("connected", 1); note(`已連上 ${cfg.host}:${cfg.port}`); log("connect", cfg.host);
    send({ [KEY.cmd]: "status" });
  });
  sock.on("data", onData);
  sock.on("error", (e) => note("連線錯誤：" + e.message));
  sock.on("close", () => {
    const was = connected, lived = Date.now() - connectedAt;
    connected = false; sentQ = []; out("connected", 0);
    // 斷線：清掉狀態與回零（重連後等第一筆 status），正在去的目標也不再當作參考
    if (st.state !== null) { st.state = null; out("state", "未連線"); }
    if (st.homed !== null) { st.homed = null; out("homed", 0); }
    if (st.moving !== null) { st.moving = null; out("moving", 0); }
    lastTarget = null;
    if (was) {
      log("disconnect", cfg.host);
      if (!selfClose && lived < KICK_MS) kicks++; else if (lived >= KICK_MS) kicks = 0;
      if (kicks >= 2) note(`連上幾秒就被斷了 ${kicks} 次：可能有另一個程式連著 ${cfg.host}:${cfg.port}（同一台機台只能有一個程式連；終端機測試請改用 curl）`);
      else note("連線中斷，2 秒後重連");
    }
    setTimeout(connect, 2000); // 自動重連
  });
}
function dropConn() { selfClose = true; if (sock) sock.destroy(); }
function reconnectTo(host, port) {
  cfg.host = String(host); cfg.port = Number(port) || 5000;
  if (st.travel !== null) { st.travel = null; out("travel", 0); showRange(); }   // 換連：行程上限等新連線的第一筆 status
  note(`改連 ${cfg.host}:${cfg.port}`);
  saveSettings("host");
  dropConn(); // close 事件會在 2 秒後用新的位址重連
}
function send(obj) {
  if (!connected || !sock) return false;
  sock.write(JSON.stringify(obj) + "\n");
  sentQ.push(obj[KEY.cmd]); if (sentQ.length > 50) sentQ.shift();
  return true;
}
setInterval(() => send({ [KEY.cmd]: "status" }), 500); // 輪詢狀態，兼心跳（v2 不必另外 ping）
// 半斷偵測：路由器斷一下、機台斷電沒送 FIN 時，socket 不一定馬上 close，畫面會一直顯示已連線。
setInterval(() => {
  if (!sock || sock.destroyed) return;
  const now = Date.now();
  if (connected && now - lastRx > STALE_MS) {
    note(`${Math.round((now - lastRx) / 1000)} 秒沒有收到機台回應，斷開重連`); log("stale", cfg.host);
    dropConn();                                     // close 事件會在 2 秒後重連
  } else if (!connected && now - connectAt > CONNECT_MS) {
    note(`${CONNECT_MS / 1000} 秒還沒連上 ${cfg.host}，重來`); log("connect-timeout", cfg.host);
    dropConn();
  }
}, 1000);

// ------------------------------------------------------------------ 回應
let protoWarned = false, lastError = null;
function onData(d) {
  lastRx = Date.now();
  buf += d;
  let i;
  while ((i = buf.indexOf("\n")) >= 0) {
    const line = buf.slice(0, i).trim();   // 機台回 CRLF：trim 會去掉 \r
    buf = buf.slice(i + 1);
    if (!line) continue;
    const cmd = sentQ.length ? sentQ.shift() : "";
    let obj;
    try { obj = JSON.parse(line); } catch (e) { note("看不懂的回應：" + line.slice(0, 80)); continue; }
    out("raw", ...words(clean(line)));
    handle(obj, line, cmd);
  }
}
const HINT = {
  "not homed": "機台這次上電還沒回零完成，程式會等 homed 與 READY 再送",
  "not ready": "機台狀態不是 READY 或 MOVING，等狀態恢復再送",
  "busy": "機台在移動或回零中，等 READY",
  "setup mode": "控制板的 Wi-Fi 設定熱點開著，請通知現場人員",
  "no fault": "沒有故障時送了 reset，可以不管",
  "lockout: power cycle": "LOCKOUT：軟體解不開，要現場切電源重開",
};
function handle(obj, line, cmd) {
  if (obj.proto !== undefined && obj.proto !== st.proto) { st.proto = obj.proto; out("proto", obj.proto); }
  if (obj.proto !== undefined && Number(obj.proto) !== PROTO && !protoWarned) {
    protoWarned = true; note(`協議版本不符：機台 proto=${obj.proto}，這版程式是 ${PROTO}（韌體 0.3.1）`); log("proto", line);
  }
  if (obj.fw !== undefined && String(obj.fw) !== st.fw) { st.fw = String(obj.fw); out("fw", st.fw); }
  if (typeof obj.mode === "string" && obj.mode !== st.mode) {
    st.mode = obj.mode; out("mode", obj.mode); log("mode", obj.mode);
    if (obj.mode !== "normal") note(`機台是 ${obj.mode} 模式（安裝中）：展期應為 normal，請現場人員調完切回`);
  }
  if (obj.homed !== undefined && (obj.homed === true) !== st.homed) { st.homed = obj.homed === true; out("homed", st.homed ? 1 : 0); log("homed", st.homed); }
  if (typeof obj.travel_max_mm === "number" && obj.travel_max_mm > 0 && obj.travel_max_mm !== st.travel) {
    st.travel = obj.travel_max_mm; out("travel", st.travel); log("travel", st.travel); showRange();
  }
  if (typeof obj.target_mm === "number" && Math.round(obj.target_mm) !== st.target) { st.target = Math.round(obj.target_mm); out("target_mm", st.target); }
  if (obj.moving !== undefined && (obj.moving === true) !== st.moving) { st.moving = obj.moving === true; out("moving", st.moving ? 1 : 0); }
  // fault：照 status 更新（有值＝裝置出問題、已停下）
  if (obj.fault !== undefined) {
    const f = obj.fault === null || obj.fault === "" || obj.fault === false ? "" : (typeof obj.fault === "object" ? JSON.stringify(obj.fault) : String(obj.fault));
    if (f !== st.fault) { st.fault = f; out("fault", f || "無"); log("fault", f || "cleared"); }
  }
  // error：這筆指令沒被接受。原文留到下一次成功的 goto
  const err = obj.error !== undefined && obj.error !== null && obj.error !== "" ? String(obj.error) : (obj.ok === false ? "ok:false" : "");
  if (err) {
    const same = lastError && lastError.text === err && lastError.cmd === cmd;
    lastError = { text: err, cmd, at: Date.now() };
    out("error", err, `（${cmd || "指令"}，${hhmmss()}）`);
    if (!same) { log("error", `${cmd} ${line}`); if (HINT[err]) note(HINT[err]); }
  } else if (cmd === "goto" && lastError) {
    lastError = null; out("error", "無");
  }
  if (cmd === "stop" && closing) closing.replied = true;
  if (obj[cfg.statekey] !== undefined) setState(String(obj[cfg.statekey]));
  if (typeof obj[cfg.poskey] === "number") setPos(obj[cfg.poskey]);
  if (closing && closing.replied && !isMoving(obj)) closeDone(true);
}
function isMoving(obj) {   // 這一行回應說它在動嗎：有 moving 欄位看 moving，沒有就看 state
  if (obj.moving !== undefined) return obj.moving === true;
  const s = obj[cfg.statekey] !== undefined ? String(obj[cfg.statekey]) : st.state;
  return s === "MOVING" || s === "HOMING";
}
function setState(s) {
  if (s === st.state) return;
  const prev = st.state; st.state = s; out("state", s); log("state", `${prev} -> ${s}`);
  if (s === "FAULT" || s === "LOCKOUT") {   // 故障：留著的目標清掉，回零後不會自己走（審查 12/6 第 2 項）
    if (pending) log("pending-dropped", `${s} ${JSON.stringify(pending)}`);
    pending = null; heldNote = "";
    if (autoOn) { setAuto(0); note(`狀態 ${s}，自動模式已關`); }
  }
  if (s === "LOCKOUT") note("LOCKOUT：1 小時內故障 3 次，軟體解不開，要現場切電源重開");
  else if (s === "FAULT") note("FAULT：裝置已停下，看「故障」那一格的原文；現場確認沒有卡住後才按 reset");
  else if (s === "HOMING") note("機台回零中（往上走到頂），等它完成，不用按任何鍵");
  else if (s === "INIT") note("機台開機中，等它回零");
}

// ------------------------------------------------------------------ 位置、速度、k
let hist = [], move = null, lastLogPos = null;
function setPos(p) {
  const now = Date.now();
  if (pos === null || Math.abs(p - pos) >= 0.5) { if (move) move.lastMoveAt = now; }
  pos = p; out("pos", Math.round(p));
  hist.push([now, p]);
  while (hist.length > 2 && now - hist[0][0] > 2000) hist.shift();
  const span = (hist[hist.length - 1][0] - hist[0][0]) / 1000;
  const speed = span >= 0.8 ? Math.abs(hist[hist.length - 1][1] - hist[0][1]) / span : 0;
  out("speed", Math.round(speed * 10) / 10);
  if (move && span >= 1.5) { move.peak = Math.max(move.peak, speed); move.speeds.push([now, speed]); }
  if (lastLogPos === null || Math.abs(p - lastLogPos) >= 5) { log("pos", ""); lastLogPos = p; }
}
// 這一段走完了沒有（審查 12/6 第 4 項）：機台有 moving 欄位就看它（先看到 true、再看到 false）；
// 沒有 moving 欄位的舊機台才看位置停了 1.5 秒（慢速時每 0.5 秒動不到 0.5 mm，會被誤判成停下）
setInterval(() => {
  if (!move || pos === null) return;
  const now = Date.now();
  const dist = Math.abs(pos - move.p0);
  if (st.moving === true) move.sawMoving = true;
  const done = st.moving === null ? now - move.lastMoveAt > 1500 : (move.sawMoving && st.moving === false);
  if (done && st.moving !== null) move.lastMoveAt = now;
  if (done && dist >= DEADBAND_MM) finishMove(dist);
  else if (done && move.sawMoving) move = null;
  else if (now - move.t0 > 600000) move = null;
}, 250);
const K_MIN_RPM = 30;   // 低於這個 rpm，每 0.5 秒的位置變化太小，量出來的速度不準，不拿來算 k
function finishMove(dist) {
  const sec = (move.lastMoveAt - move.t0) / 1000;
  const avg = dist / Math.max(sec, 0.1);
  const peak = move.peak || avg;
  const text = `${Math.round(dist)} mm 走了 ${sec.toFixed(1)} 秒，平均 ${avg.toFixed(1)} mm/s，最快 ${peak.toFixed(1)} mm/s，rpm ${move.rpm}`;
  out("move", ...words(text)); log("move", text);
  // 只有真的跑到最高速、維持 2 秒以上，才用最快速度算 k；太短的一段還在加速就停了，算出來會偏低
  const top = move.speeds.filter((s) => s[1] >= 0.95 * peak);
  const plateau = top.length >= 2 ? (top[top.length - 1][0] - top[0][0]) / 1000 : 0;
  if (move.why === "auto") {
    // 自動模式的段落不更新 k（審查 12/6 第 4 項：填滿模式常在 10 到 50 rpm，量不準）
  } else if (move.rpm > 0 && move.rpm < K_MIN_RPM) {
    note(`這段 rpm ${move.rpm} 太慢，量不準，k 不更新：量 k 請用 ${K_MIN_RPM} rpm 以上走遠一點`);
  } else if (move.rpm > 0 && plateau >= 2) {
    cfg.k = Math.round((peak / move.rpm) * 100000) / 100000;
    out("k", cfg.k); note(`量到 k = ${cfg.k}（每 1 rpm ${cfg.k} mm/s）`); saveSettings("k");
  } else if (move.rpm > 0) {
    note("這段沒有維持在最高速，k 不更新：請走遠一點，或把 acc 調大");
  }
  move = null;
}

// ------------------------------------------------------------------ goto（節流照穀米的建議）
const clamp = (v, lo, hi) => Math.min(hi, Math.max(lo, v));
const clampRpm = (r) => clamp(Math.round(Number(r)) || RPM_MIN, RPM_MIN, RPM_MAX);
const clampAcc = (a) => clamp(Math.round(Number(a)) || 0, 0, ACC_MAX);
function canGoto() {   // 已連線、READY 或 MOVING、已回零、讀到行程上限
  return connected && (st.state === "READY" || st.state === "MOVING") && st.homed === true && st.travel > 0;
}
function whyNot() {
  if (!connected) return "還沒連上機台";
  if (st.state !== "READY" && st.state !== "MOVING") return st.state ? `機台狀態是 ${st.state}（要 READY）` : "還沒收到機台狀態";
  if (st.homed !== true) return st.state === "READY" ? "機台 READY 但還沒回零（回零中被停止過）：等回零，或按「重新回零 home」" : "機台還沒回零完成（homed 不是 true）";
  if (!(st.travel > 0)) return "還沒讀到行程上限 travel_max_mm";
  return "";
}
let lastGotoAt = 0, lastTarget = null, lastRpm = 0, pending = null, pendingWhy = "", heldNote = "";
function requestGoto(depth, rpm, acc, why) {
  const n = Number(depth);
  if (!Number.isFinite(n)) return false;
  if (st.state === "FAULT" || st.state === "LOCKOUT") {   // 故障中按的目標不留著：現場 reset（或從網頁 reset）回零後不會自己走（審查 12/6 第 2 項）
    note(`狀態是 ${st.state}，目標沒有送也沒有留著；排除故障、回到 READY 後再按`); return false;
  }
  const d = st.travel > 0 ? Math.round(clamp(n, DEPTH_MIN, st.travel)) : Math.round(Math.max(DEPTH_MIN, n));
  const ref = (st.state === "MOVING" || st.moving) && lastTarget !== null ? lastTarget : pos;
  if (canGoto() && ref !== null && Math.abs(d - ref) < DEADBAND_MM) { note(`和${ref === lastTarget ? "正在去的目標" : "目前位置"}差不到 ${DEADBAND_MM} mm，沒送`); return false; }
  pending = { [KEY.cmd]: "goto", [KEY.depth]: d, [KEY.rpm]: clampRpm(rpm), [KEY.acc]: clampAcc(acc) };
  pendingWhy = why;
  if (!canGoto()) { heldNote = `${whyNot()}：目標 ${d} mm 先留著，可以走時再送`; note(heldNote); }
  flushGoto();
  return true;
}
function flushGoto() {
  if (!pending || !canGoto() || Date.now() - lastGotoAt < MIN_GOTO_MS) return;
  pending[KEY.depth] = Math.round(clamp(pending[KEY.depth], DEPTH_MIN, st.travel));   // 送之前再夾一次（行程上限可能改過）
  if (!send(pending)) return;
  lastTarget = pending[KEY.depth]; lastRpm = pending[KEY.rpm]; lastGotoAt = Date.now();
  move = pos !== null ? { t0: Date.now(), lastMoveAt: Date.now(), p0: pos, rpm: lastRpm, peak: 0, speeds: [], why: pendingWhy, sawMoving: false } : null;
  out("sent", ...words(clean(JSON.stringify(pending)))); log("goto", `${pendingWhy} ${JSON.stringify(pending)}`);
  if (heldNote && lastNote === heldNote) note(`留著的目標 ${lastTarget} mm 已送出`);
  heldNote = ""; pending = null;
}
setInterval(flushGoto, 100);

// ------------------------------------------------------------------ 閉館的 stop：每 2 秒重試、最多 60 秒，確認 moving:false 才結束
let closing = null;
function closeStop() {
  closeCancel();
  closing = { t0: Date.now(), tries: 0, replied: false, why: "" };
  closeTry();
  if (closing) closing.timer = setInterval(closeTry, STOP_RETRY_MS);
}
function closeTry() {
  if (!closing) return;
  if (Date.now() - closing.t0 >= STOP_GIVEUP_MS) { closeDone(false); return; }
  if (st.state === "HOMING" || st.state === "INIT") {   // 回零中不送停止：打斷回零，隔天會 READY 但 homed:false（審查 12/6 第 1 項）
    if (!closing.homing) { closing.homing = true; note(`閉館：機台在 ${st.state}（回零），不打斷，回零完成後再送停止`); log("hours", "close wait-homing"); }
    closing.t0 = Date.now(); closing.why = "機台一直在回零"; return;   // 60 秒從回零完成後才開始算
  }
  if (closing.replied && lastError && lastError.cmd === "stop") closing.why = "停止被拒：" + lastError.text;
  if (send({ [KEY.cmd]: "stop" })) { closing.tries++; closing.replied = false; log("stop", "hours try " + closing.tries); }
  else closing.why = "沒連上機台";
}
function closeDone(ok) {
  if (!closing) return;
  const c = closing; closeCancel();
  if (ok) {
    note(`閉館：已送停止，確認停下，吊件停在原處（深度 ${pos === null ? "未知" : Math.round(pos)} mm）` + (pausedByHours ? "；開館時自動模式會重新開始" : ""));
    log("hours", "close stop-confirmed tries " + c.tries);
  } else {
    note(`閉館：60 秒內沒能確認吊件停下（${c.why || "停止沒有回應"}，送了 ${c.tries} 次）。請現場確認，必要時切斷裝置電源`);
    log("hours", "close stop-unconfirmed tries " + c.tries + " " + c.why);
  }
}
function closeCancel() { if (closing) clearInterval(closing.timer); closing = null; }

// ------------------------------------------------------------------ 自動模式（走法 C）
let pausedByHours = false;   // 自動模式是閉館時被停掉的（開館時重新打開）
let autoOn = false, autoTimer = null, nextAt = 0, autoCur = null, autoDir = 1, lastLeft = -1, prevWant = null, autoWait = "";
let eff = null, effAt = 0, effMissNoted = false;
let effWaitSince = 0, effWaitFrom = 0;   // 開館恢復自動模式：等第一筆新的破碎度（最多 EFF_WAIT_MS），不用前一天的值
const EFF_WAIT_MS = 15000;
let autoHomeSent = false;                // 開館或打開自動模式後，看到 READY 但 homed:false，自動送過一次 home 了沒有
function setAuto(v) {
  autoOn = Number(v) ? true : false; effWaitSince = 0;
  out("auto", autoOn ? 1 : 0);
  clearInterval(autoTimer); autoTimer = null; lastLeft = -1; autoWait = "";
  if (autoOn && !(cfg.k > 0)) {
    autoOn = false; out("auto", 0);
    note("自動模式要先有 k：在 ③ 量速度走一段，或在 k 那格手動填（預設 0.0393）");
    return;
  }
  if (autoOn) {
    autoCur = null; prevWant = null; nextAt = Date.now(); autoHomeSent = false;
    autoTimer = setInterval(autoTick, 250);
    note(`自動模式開始，每 ${cfg.interval} 秒一個目標（${cfg.speedmode ? `固定 ${clampRpm(cfg.fixrpm)} rpm` : "填滿間隔慢慢走"}）`); log("auto", "on");
  } else { out("countdown", 0); log("auto", "off"); }
}
function autoBlock() {   // 現在不能走下一步的原因；空字串＝可以走
  const w = whyNot();
  if (w) return w;
  if (pos === null) return "還沒有目前深度";
  if (st.mode && st.mode !== "normal") return `機台在安裝模式（${st.mode}），等它切回 normal`;
  if (st.moving === true || st.state === "MOVING") return "上一段還在走，走完再走下一步";
  if (effWaitSince && !cfg.fake) {
    if (effAt > effWaitFrom || Date.now() - effWaitSince >= EFF_WAIT_MS) effWaitSince = 0;
    else return "開館：等主控送來新的破碎度（最多 15 秒）";
  }
  return "";
}
function autoTick() {
  const left = Math.max(0, Math.ceil((nextAt - Date.now()) / 1000));
  if (left !== lastLeft) { out("countdown", left); lastLeft = left; }
  if (Date.now() < nextAt) return;
  const b = autoBlock();
  if (b && !autoHomeSent && connected && st.state === "READY" && st.homed === false) {
    // READY 但沒回零（例如回零中被停止過）：自動送一次 home。這是機台的回零，不是 reset（審查 12/6 第 1 項）
    autoHomeSent = true;
    const sent = send({ [KEY.cmd]: "home" }); log("home", "auto " + (sent ? "" : "not-sent"));
    note(sent ? "機台 READY 但還沒回零：自動送一次 home（回零，不是 reset），回零完成才走第一步" : "機台還沒回零，home 沒送出（沒連上）");
    autoWait = ""; return;
  }
  if (b) { if (b !== autoWait) { autoWait = b; note("自動模式等待：" + b); } return; }   // 不前進計時，等到可以走
  autoWait = "";
  nextAt = Date.now() + cfg.interval * 1000;
  autoStep();
}
function autoData() {   // 這一步用的資料 0 到 1，和它的來源
  if (cfg.fake) {   // 測試用假數據：每段在上一個值附近走一步（最多 ±0.3），偶爾不變，碰到 0 或 1 就停在邊上
    cfg.data = Math.random() < 0.2 ? cfg.data : clamp(cfg.data + (Math.random() - 0.5) * 0.6, 0, 1);
    cfg.data = Math.round(cfg.data * 1000) / 1000; out("data", cfg.data);
    return { v: cfg.data, src: "假數據" };
  }
  if (eff !== null && Date.now() - effAt < EFF_FRESH_MS) {
    effMissNoted = false; cfg.data = eff; out("data", eff);
    return { v: eff, src: "破碎度" };
  }
  if (!effMissNoted) { effMissNoted = true; note("沒有收到主控的破碎度（指揮沒在跑或只開了吊件視窗），先用滑桿的值"); }
  return { v: clamp(cfg.data, 0, 1), src: "滑桿" };
}
// 範圍與步伐（mm），由行程上限的百分比換算
function geometry() {
  const T = st.travel;
  const a = clamp(Math.min(cfg.bandlo, cfg.bandhi), 0, 100), b = clamp(Math.max(cfg.bandlo, cfg.bandhi), 0, 100);
  const lo = Math.max(DEPTH_MIN, T * a / 100), hi = Math.max(lo, T * b / 100);
  const s1 = clamp(Math.min(cfg.steplo, cfg.stephi), 0, 100), s2 = clamp(Math.max(cfg.steplo, cfg.stephi), 0, 100);
  return { lo, hi, span: hi - lo, stepmin: T * s1 / 100, stepmax: T * s2 / 100 };
}
function showRange() {
  if (!(st.travel > 0)) { out("range", "還沒讀到行程上限"); return; }
  const g = geometry(), r = Math.round;
  out("range", `範圍 ${r(g.lo)} 到 ${r(g.hi)} mm，步伐 ${r(g.stepmin)} 到 ${r(g.stepmax)} mm（行程上限 ${st.travel}）`);
}
function autoStep() {
  const g = geometry(), { lo, hi, span } = g;
  const data = autoData();
  const fill = !cfg.speedmode;
  const pause = cfg.pausemin + Math.random() * Math.max(0, cfg.pausemax - cfg.pausemin);
  const movesec = Math.max(cfg.interval - pause, cfg.interval * 0.5);   // 填滿模式：這一段要走多久（間隔減掉停的時間）
  // 最小步伐：填滿模式下步伐太短，用最低速度也會太早走完，所以至少走 vmin × movesec（vmin 0.4 時約 60 到 70 mm，比行程 10% 小，平常不會撐大）
  const stepmin = Math.min(fill ? Math.max(g.stepmin, cfg.vmin * movesec) : g.stepmin, g.stepmax, span);
  if (span < stepmin || span < DEADBAND_MM) { note("範圍比最小步伐還小，請把範圍放寬"); return; }
  const cur = autoCur === null ? clamp(pos, lo, hi) : autoCur;  // 從上一個目標算；第一次從目前位置
  const v01 = clamp(data.v, 0, 1);
  const want = cfg.flip ? lo + v01 * span : hi - v01 * span;    // 預設：資料 1 在最頂端那一側（深度最小）
  const d = want - cur;
  const prevW = prevWant; prevWant = want;
  const dataMoved = prevW === null || Math.abs(want - prevW) >= DEADBAND_MM;  // 這一次資料有沒有在變
  let step, why;
  if (dataMoved && Math.abs(d) >= stepmin) {                   // 資料在變、差距夠大：跟著走，不超過最大步伐
    step = Math.sign(d) * Math.min(Math.abs(d), g.stepmax); why = "跟資料";
  } else if (dataMoved) {                                          // 資料在變但差距小：照資料變化的方向走最小步伐
    autoDir = Math.sign(want - (prevW === null ? cur : prevW)) || autoDir;
    step = autoDir * stepmin; why = "資料小變 最小步";
  } else if (Math.abs(d) > g.stepmax) {                            // 資料沒變但離太遠：往資料值走回去
    step = Math.sign(d) * Math.min(Math.abs(d), g.stepmax); why = "拉回資料";
  } else {                                                         // 資料沒變：走最小步伐，方向像 drunk
    if (Math.random() < 1 / 3) autoDir = -autoDir;                 // 平均同一方向走三步再換
    step = autoDir * stepmin; why = "資料平 隨機";
  }
  if (Math.abs(cur + step - want) > g.stepmax && Math.abs(cur + step - want) > Math.abs(d)) {
    step = -step; autoDir = -autoDir; why += " 拉回";               // 不離資料值超過最大步伐
  }
  if (cur + step < lo || cur + step > hi) { step = -step; autoDir = -autoDir; why += " 碰邊折返"; }
  const next = clamp(cur + step, lo, hi);
  const dist = Math.abs(next - pos);
  let rpm, how;
  if (fill) {
    const v = clamp(dist / movesec, cfg.vmin, cfg.vmax);              // mm/s：大約在 movesec 內走完
    rpm = clamp(Math.round(v / cfg.k), RPM_MIN, Math.min(cfg.rpmmax, RPM_MAX));
    const sec = dist / (rpm * cfg.k);
    how = `填滿 ${(rpm * cfg.k).toFixed(1)}mm/s 約${Math.round(sec)}秒`;
  } else {
    rpm = clampRpm(cfg.fixrpm);
    const sec = dist / (rpm * cfg.k);
    how = `固定 ${(rpm * cfg.k).toFixed(1)}mm/s 約${Math.round(sec)}秒 走完等下一步`;
  }
  if (requestGoto(next, rpm, cfg.acc, "auto")) {
    autoCur = next;
    out("auto_target", data.src, Math.round(v01 * 100) / 100, "深度", Math.round(next), "rpm", rpm, why, how);
    log("auto-step", `${data.src} ${v01} want ${Math.round(want)} next ${Math.round(next)} rpm ${rpm} ${why}`);
  }
}
// ------------------------------------------------------------------ 從 Max 來的訊息
let resetArmed = 0;
const handlers = {
  stomach: () => reconnectTo("stomach.local", 5000),
  ip: (a, b, c, d) => {
    const n = [a, b, c, d].map((v) => clamp(Math.round(Number(v)) || 0, 0, 255));
    cfg.ip = n.join(".");
  },
  useip: () => reconnectTo(cfg.ip, 5000),
  mock: () => reconnectTo(MOCK.host, MOCK.port),
  host: (h, p) => reconnectTo(h, p || 5000),
  go: () => requestGoto(cfg.target, cfg.rpm, cfg.acc, "manual"),
  goto: (d, r, a) => requestGoto(d, r === undefined ? cfg.rpm : r, a === undefined ? cfg.acc : a, "manual"),
  nudge: (mm) => { if (pos === null) note("還沒有目前深度"); else requestGoto(pos + Number(mm), cfg.rpm, cfg.acc, "nudge"); },
  stop: () => {   // 不節流
    pending = null; heldNote = ""; lastTarget = null;
    const sent = send({ [KEY.cmd]: "stop" }); log("stop", sent ? "" : "not-sent");
    if (autoOn) setAuto(0);
    note(sent ? "已送停止" : "沒連上機台，停止沒有送出。吊件若還在動，請現場切斷裝置電源");
  },
  reset: () => {   // 只在 FAULT 時送，而且要 5 秒內按兩次（reset 後裝置會自己回零）
    if (st.state === "LOCKOUT") { note("LOCKOUT 用 reset 解不開，要現場切電源重開"); resetArmed = 0; return; }
    if (st.state !== "FAULT") { note(`狀態是 ${st.state || "未連線"}，不是 FAULT，reset 沒送`); resetArmed = 0; return; }
    if (!resetArmed || Date.now() - resetArmed > RESET_CONFIRM_MS) {
      resetArmed = Date.now();
      note("確定要清除故障？請先確認裝置沒有卡住。5 秒內再按一次 reset 才會送出（送出後裝置會往上回零）");
      return;
    }
    resetArmed = 0; pending = null; heldNote = "";   // 回零後不會自己走去舊目標
    const sent = send({ [KEY.cmd]: "reset" }); log("reset", sent ? "" : "not-sent");
    note(sent ? "已送 reset：裝置會先回零（往上走到頂），回到 READY 才能再走" : "沒連上機台，reset 沒有送出");
  },
  home: () => {
    if (connected && st.state && st.state !== "READY") { note(`home 只在 READY 時接受，現在是 ${st.state}，沒送`); return; }
    const sent = send({ [KEY.cmd]: "home" }); log("home", sent ? "" : "not-sent");
    note(sent ? "已送 home：裝置會往上走到頂重新回零，完成後回到 READY" : "沒連上機台，home 沒有送出");
  },
  auto: (v) => { pausedByHours = false; setAuto(v); },
  eff: (v) => {   // 主控指揮送來的破碎度（cl_conductor.js 每 10 秒經 cl_lift_eff 送一次）
    const n = Number(v);
    if (!Number.isFinite(n)) return;
    eff = Math.round(clamp(n, 0, 1) * 1000) / 1000; effAt = Date.now(); out("eff", eff);
  },
  // 開閉館：0＝閉館：不論自動模式有沒有開都送 stop（重試到確認停下），停在原處；自動模式開著就記住、關掉
  //         1＝開館：若自動模式是閉館時停掉的就重新打開（等回零、READY 才走第一步）
  hours: (v) => {
    if (Number(v)) {
      if (closing) { closeCancel(); log("hours", "open stop-retry-cancelled"); }
      if (pausedByHours) {
        pausedByHours = false; log("hours", "open auto-on"); setAuto(1);
        effWaitSince = Date.now(); effWaitFrom = effAt;
        note("開館：自動模式重新開始，等機台回零、READY 與新的破碎度才走第一步");
      }
      else log("hours", "open");
    } else {
      if (autoOn) pausedByHours = true;
      pending = null; heldNote = "";
      if (autoOn) setAuto(0);
      log("hours", "close" + (pausedByHours ? " auto-paused" : ""));
      if (st.state !== "HOMING" && st.state !== "INIT") note("閉館：送停止中，等機台回報停下");
      closeStop();
    }
  },
  keys: (s, p) => { cfg.statekey = String(s); cfg.poskey = String(p); note(`狀態欄位用 ${s}，深度欄位用 ${p}`); },
};
const NUMS = ["rpm", "acc", "target", "interval", "pausemin", "pausemax", "bandlo", "bandhi", "steplo", "stephi", "speedmode", "fixrpm",
  "vmin", "vmax", "rpmmax", "k", "data", "fake", "flip"];
for (const name of NUMS) {
  handlers[name] = (v) => {
    let n = Number(v);
    if (!Number.isFinite(n)) return;
    if (name === "k" && !(n > 0) && cfg.k > 0 && Date.now() - startAt < 5000) return;   // 剛啟動時面板重送的 0 不蓋掉存檔讀回的 k
    if (name === "rpm" || name === "fixrpm") n = clampRpm(n);
    if (name === "acc") n = clampAcc(n);
    const prev = cfg[name];
    cfg[name] = n;
    if (name === "k" && n > 0 && n !== prev) saveSettings("k");
    if (name === "data") out("data", n);   // 滑桿旁的數字跟著顯示
    if (name === "interval" && autoOn) nextAt = Math.min(nextAt, Date.now() + n * 1000);
    if (["bandlo", "bandhi", "steplo", "stephi"].includes(name)) showRange();
  };
}
// 同一台電腦只讓一份 cl_lift.js 連機台（v1.15 上機核對 12/6 加）：Max 啟動時會還原上次開著的吊件視窗，
// 主控又照開館規則再開一個，兩份會搶控制板唯一的那條 TCP 連線、互相踢掉。先占本機 TCP 9161 當鎖，占不到的那份不連、不收指令、不更新面板。
// 離線測試在同一個 node 裡載入好幾份，設環境變數 CL_LIFT_NOLOCK=1 跳過。
const LOCK_PORT = 9161;
function start() {
  maxAPI.addHandlers(handlers);
  out("connected", 0); out("auto", 0); out("state", "未連線"); out("error", "無"); out("fault", "無");
  out("k", cfg.k);   // 存檔讀回的 k（沒有存檔就是預設 0.0393）先顯示在面板，ready 之後面板重送的就是這個值
  out("ip", ...cfg.ip.split(".").map(Number));   // IP 欄顯示 吊件設定.json 存的值
  showRange();
  if (saved.host) note(`讀到 吊件設定.json：連 ${cfg.host}:${cfg.port}，k = ${cfg.k}`);
  connect();
  out("ready", 1);   // patch 收到後把面板上的數字再送一次（node 還沒啟動時送的會被丟掉）
}
if (process.env.CL_LIFT_NOLOCK) start();
else {
  const lock = net.createServer((c) => c.destroy());
  lock.once("error", (e) => {
    if (e.code === "EADDRINUSE") {
      log("duplicate", `另一份吊件控制已在執行（本機 ${LOCK_PORT} 被占用），這一份不連機台`);
      maxAPI.post("吊件控制：已經有另一個吊件控制視窗在執行，這個視窗不連機台、不收指令，請把多開的這一個關掉");
    } else { log("lock-error", String(e.code || e)); start(); }   // 其他錯誤（例如不准開埠）照常啟動，不擋
  });
  lock.once("listening", start);
  lock.listen(LOCK_PORT, "127.0.0.1");
  lock.unref();
}
