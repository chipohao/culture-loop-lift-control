// cl_lift.js：Culture Loop 吊件測試（node.script 用）
//
// 以穀米《機械胃升降裝置 Max/MSP 整合指南》（2026-11-27）的 stomach.js 為底：
//   TCP 埠 5000、一行一筆 JSON、每秒 ping、每 0.5 秒 status、goto 最短間隔 2 秒、差不到 20 mm 不送。
// 另外加上：
//   記住 rpm／acc／目標深度（面板改數字就好）、量速度並算出 k（每 1 rpm 幾 mm/s）、
//   自動模式（每隔一段時間送一個目標，最小最大步伐，速度依距離算：走到下一個目標前只停 10 到 30 秒）、寫紀錄檔（紀錄/ 資料夾）。
// 主控 v1.12（2026-11-29）起，這份和 2026-11-28 帶去穀米測試的 吊件測試 那份不同：自動模式改成幾乎一直在動，見 autoStep。
// 只用 Node 內建模組，不必 npm install。
//
// 協議裡的鍵名（cmd、depth_mm、state、pos_mm）照整合指南寫；穀米的協議文件如果不一樣，改下面的 KEY 就好。

const maxAPI = require("max-api");
const net = require("net");
const fs = require("fs");
const path = require("path");

const KEY = { cmd: "cmd", depth: "depth_mm", rpm: "rpm", acc: "acc" };
const MIN_GOTO_MS = 2000;            // goto 最短間隔（穀米建議）
const DEADBAND_MM = 20;              // 差不到這麼多就不送（穀米建議）
const DEPTH_MIN = 5, DEPTH_MAX = 3000; // 韌體的行程：深度往下為正，0 是開機時的位置
const MOCK = { host: "127.0.0.1", port: 5050 }; // 假機台（_source/假機台.py）
const MOCK_K = 0.5;                  // 模擬機台預設每 1 rpm 走 0.5 mm/s（吊件模擬/模擬機台網頁.py 的 --mmps-per-rpm）

const cfg = {
  host: "stomach.local", port: 5000, ip: "192.168.1.100",
  rpm: 300, acc: 200, target: 500,
  interval: 180, pausemin: 10, pausemax: 30,   // 每段走完到下一個目標之間，只停這麼久（秒，隨機）
  bandmin: 100, bandmax: 1100,
  stepmin: 300, stepmax: 900,
  vmin: 2, vmax: 10,   // 自動模式的速度範圍 mm/s（給穀米的需求草稿：最高約 10）
  rpmmax: 300,         // 安全上限：算出來的 rpm 不超過這個
  k: 0,          // 每 1 rpm 幾 mm/s；0 表示還沒量，自動模式不能換算速度，不會開始（連模擬機台時先用 0.5）
  data: 0.5,     // 模擬資料：目標高度 0（最低）到 1（最高）
  fake: 1,       // 1＝自動模式每段自己產生一個假數據（慢慢亂走）；0＝用面板滑桿的值
  statekey: "state", poskey: "pos_mm",
};

// ------------------------------------------------------------------ 輸出
// 送給 Max 前，有空白的字串拆成幾個字、像數字的字轉成數字：Max 才不會在畫面上加引號
function atoms(a) { return a.flatMap((v) => typeof v === "string" ? v.split(/\s+/).filter(Boolean).map((w) => /^-?\d+(\.\d+)?$/.test(w) ? Number(w) : w) : [v]); }
function out(name, ...a) { maxAPI.outlet(name, ...atoms(a)).catch(() => {}); }
function words(s) { return String(s).split(/\s+/).filter(Boolean); }
function clean(s) { return String(s).replace(/[{}"]/g, "").replace(/,/g, " ").replace(/:/g, "="); }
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
    fs.appendFileSync(logFile, [t, event, state, pos, lastTarget, lastRpm || "", detail].map(csv).join(",") + "\n");
  } catch (e) { maxAPI.post("lift: 寫紀錄失敗 " + e.message); }
}

// ------------------------------------------------------------------ 連線（照穀米的 stomach.js）
let sock = null, buf = "", connected = false;
function where() { return (cfg.host === MOCK.host ? "本機模擬機台 " : "") + cfg.host + ":" + cfg.port; }
function connect() {
  buf = "";
  out("host", where());
  sock = net.createConnection({ host: cfg.host, port: cfg.port });
  sock.setEncoding("utf8");
  sock.on("connect", () => {
    connected = true; out("connected", 1); note(`已連上 ${cfg.host}:${cfg.port}`); log("connect", cfg.host);
    send({ [KEY.cmd]: "status" });
  });
  sock.on("data", onData);
  sock.on("error", (e) => note("連線錯誤：" + e.message));
  sock.on("close", () => {
    if (connected) { note("連線中斷，2 秒後重連"); log("disconnect", cfg.host); }
    connected = false; out("connected", 0);
    setTimeout(connect, 2000); // 自動重連
  });
}
function reconnectTo(host, port) {
  cfg.host = String(host); cfg.port = Number(port) || 5000;
  note(`改連 ${cfg.host}:${cfg.port}`);
  if (sock) sock.destroy(); // close 事件會在 2 秒後用新的位址重連
}
function send(obj) {
  if (!connected || !sock) return false;
  sock.write(JSON.stringify(obj) + "\n");
  return true;
}
setInterval(() => send({ [KEY.cmd]: "ping" }), 1000);  // 心跳，必須小於 5 秒
setInterval(() => send({ [KEY.cmd]: "status" }), 500); // 輪詢狀態

// ------------------------------------------------------------------ 回應
let state = null, pos = null, lastErr = "";
function onData(d) {
  buf += d;
  let i;
  while ((i = buf.indexOf("\n")) >= 0) {
    const line = buf.slice(0, i).trim();
    buf = buf.slice(i + 1);
    if (!line) continue;
    let obj;
    try { obj = JSON.parse(line); } catch (e) { note("看不懂的回應：" + line.slice(0, 80)); continue; }
    out("raw", ...words(clean(line)));
    handle(obj, line);
  }
}
function handle(obj, line) {
  const errs = ["error", "fault"].filter((k) => obj[k] !== undefined && obj[k] !== null && obj[k] !== "" && obj[k] !== false && obj[k] !== 0)
    .map((k) => k + "=" + (typeof obj[k] === "object" ? JSON.stringify(obj[k]) : obj[k]));
  const errText = errs.join(" ");
  if (errText && errText !== lastErr) { out("err", ...words(clean(errText))); log("error", line); }
  if (!errText && lastErr && obj[cfg.statekey] !== undefined) out("err", "無");
  if (errText || obj[cfg.statekey] !== undefined) lastErr = errText;
  if (obj[cfg.statekey] !== undefined) setState(String(obj[cfg.statekey]));
  if (typeof obj[cfg.poskey] === "number") setPos(obj[cfg.poskey]);
}
function setState(s) {
  if (s === state) return;
  const prev = state; state = s; out("state", s); log("state", `${prev} -> ${s}`);
  if ((s === "FAULT" || s === "LOCKOUT") && autoOn) { setAuto(0); note(`狀態 ${s}，自動模式已關`); }
  if (s === "LOCKOUT") note("LOCKOUT：軟體解不開，要現場切電源重開");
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
setInterval(() => {   // 停下 1.5 秒就結算這一段（不靠狀態欄位名稱，只看位置）
  if (!move || pos === null) return;
  const now = Date.now();
  const dist = Math.abs(pos - move.p0);
  if (now - move.lastMoveAt > 1500 && dist >= DEADBAND_MM) finishMove(dist);
  else if (now - move.t0 > 600000) move = null;
}, 250);
function finishMove(dist) {
  const sec = (move.lastMoveAt - move.t0) / 1000;
  const avg = dist / Math.max(sec, 0.1);
  const peak = move.peak || avg;
  const text = `${Math.round(dist)} mm 走了 ${sec.toFixed(1)} 秒，平均 ${avg.toFixed(1)} mm/s，最快 ${peak.toFixed(1)} mm/s，rpm ${move.rpm}`;
  out("move", ...words(text)); log("move", text);
  // 只有真的跑到最高速、維持 2 秒以上，才用最快速度算 k；太短的一段還在加速就停了，算出來會偏低
  const top = move.speeds.filter((s) => s[1] >= 0.95 * peak);
  const plateau = top.length >= 2 ? (top[top.length - 1][0] - top[0][0]) / 1000 : 0;
  if (move.rpm > 0 && plateau >= 2) {
    cfg.k = Math.round((peak / move.rpm) * 100000) / 100000;
    out("k", cfg.k); note(`量到 k = ${cfg.k}（每 1 rpm ${cfg.k} mm/s）`);
  } else if (move.rpm > 0) {
    note("這段沒有維持在最高速，k 不更新：請走遠一點，或把 acc 調大");
  }
  move = null;
}

// ------------------------------------------------------------------ goto（節流照穀米的建議）
let lastGotoAt = 0, lastTarget = null, lastRpm = 0, pending = null;
function requestGoto(depth, rpm, acc, why) {
  if (!connected) { note("還沒連上，沒送出"); return false; }
  if (state && state !== "READY" && state !== "MOVING") { note(`狀態是 ${state}，不送移動指令`); return false; }
  const d = Math.round(Math.min(DEPTH_MAX, Math.max(DEPTH_MIN, Number(depth))));
  const ref = state === "MOVING" && lastTarget !== null ? lastTarget : pos;
  if (ref !== null && Math.abs(d - ref) < DEADBAND_MM) { note(`和${state === "MOVING" ? "正在去的目標" : "目前位置"}差不到 ${DEADBAND_MM} mm，沒送`); return false; }
  pending = { [KEY.cmd]: "goto", [KEY.depth]: d, [KEY.rpm]: Math.round(Number(rpm)), [KEY.acc]: Math.round(Number(acc)) };
  pending._why = why;
  flushGoto();
  return true;
}
function flushGoto() {
  if (!pending || Date.now() - lastGotoAt < MIN_GOTO_MS) return;
  const why = pending._why; delete pending._why;
  if (!send(pending)) { pending._why = why; return; }
  lastTarget = pending[KEY.depth]; lastRpm = pending[KEY.rpm]; lastGotoAt = Date.now();
  move = pos !== null ? { t0: Date.now(), lastMoveAt: Date.now(), p0: pos, rpm: lastRpm, peak: 0, speeds: [] } : null;
  out("sent", ...words(clean(JSON.stringify(pending)))); log("goto", `${why} ${JSON.stringify(pending)}`);
  pending = null;
}
setInterval(flushGoto, 100);

// ------------------------------------------------------------------ 自動模式
let autoOn = false, autoTimer = null, nextAt = 0, autoCur = null, autoDir = 1, lastLeft = -1, prevWant = null;
const clamp = (v, lo, hi) => Math.min(hi, Math.max(lo, v));
function setAuto(v) {
  autoOn = Number(v) ? true : false;
  out("auto", autoOn ? 1 : 0);
  clearInterval(autoTimer); autoTimer = null; lastLeft = -1;
  if (autoOn && !(cfg.k > 0)) {
    autoOn = false; out("auto", 0);
    note("自動模式要先有 k：在 ③ 量速度走一段 50 cm 以上，或在 k 那格手動填");
    return;
  }
  if (autoOn) {
    autoCur = null; prevWant = null; nextAt = Date.now();
    autoTimer = setInterval(autoTick, 250);
    note(`自動模式開始，每 ${cfg.interval} 秒一個目標`); log("auto", "on");
  } else { out("countdown", 0); log("auto", "off"); }
}
function autoTick() {
  const left = Math.max(0, Math.ceil((nextAt - Date.now()) / 1000));
  if (left !== lastLeft) { out("countdown", left); lastLeft = left; }
  if (Date.now() < nextAt) return;
  nextAt = Date.now() + cfg.interval * 1000;
  autoStep();
}
function autoStep() {
  if (pos === null) { note("還沒有目前深度，這一次跳過"); return; }
  if (cfg.fake) {   // 假數據：每段在上一個值附近走一步（最多 ±0.3），偶爾不變，碰到 0 或 1 就停在邊上
    cfg.data = Math.random() < 0.2 ? cfg.data : clamp(cfg.data + (Math.random() - 0.5) * 0.6, 0, 1);
    cfg.data = Math.round(cfg.data * 1000) / 1000; out("data", cfg.data);
  }
  const lo = clamp(Math.min(cfg.bandmin, cfg.bandmax), DEPTH_MIN, DEPTH_MAX);
  const hi = clamp(Math.max(cfg.bandmin, cfg.bandmax), DEPTH_MIN, DEPTH_MAX);
  const span = hi - lo;
  const pause = cfg.pausemin + Math.random() * Math.max(0, cfg.pausemax - cfg.pausemin);
  const movesec = Math.max(cfg.interval - pause, cfg.interval * 0.5);   // 這一段要走多久：間隔減掉停的時間
  const stepmin = Math.min(Math.max(cfg.stepmin, cfg.vmin * movesec), cfg.stepmax, span);   // 步伐太短，用最低速度也會太早走完，所以至少走這麼遠
  if (span < cfg.stepmin) { note("範圍比最小步伐還小，請把範圍放寬"); return; }
  const cur = autoCur === null ? clamp(pos, lo, hi) : autoCur;  // 從上一個目標算；第一次從目前位置
  const want = hi - clamp(cfg.data, 0, 1) * span;               // 資料 1 是最高 = 深度最小
  const d = want - cur;
  const prevW = prevWant; prevWant = want;
  const dataMoved = prevW === null || Math.abs(want - prevW) >= DEADBAND_MM;  // 這一次資料有沒有在變
  let step, why;
  if (dataMoved && Math.abs(d) >= stepmin) {                   // 資料在變、差距夠大：跟著走，不超過最大步伐
    step = Math.sign(d) * Math.min(Math.abs(d), cfg.stepmax); why = "跟資料";
  } else if (dataMoved) {                                          // 資料在變但差距小：照資料變化的方向走最小步伐
    autoDir = Math.sign(want - (prevW === null ? cur : prevW)) || autoDir;
    step = autoDir * stepmin; why = "資料小變 最小步";
  } else if (Math.abs(d) > cfg.stepmax) {                          // 資料沒變但離太遠：往資料值走回去
    step = Math.sign(d) * Math.min(Math.abs(d), cfg.stepmax); why = "拉回資料";
  } else {                                                         // 資料沒變：走最小步伐，方向像 drunk
    if (Math.random() < 1 / 3) autoDir = -autoDir;                 // 平均同一方向走三步再換
    step = autoDir * stepmin; why = "資料平 隨機";
  }
  if (Math.abs(cur + step - want) > cfg.stepmax && Math.abs(cur + step - want) > Math.abs(d)) {
    step = -step; autoDir = -autoDir; why += " 拉回";               // 不離資料值超過最大步伐
  }
  if (cur + step < lo || cur + step > hi) { step = -step; autoDir = -autoDir; why += " 碰邊折返"; }
  const next = clamp(cur + step, lo, hi);
  const dist = Math.abs(next - pos);
  const v = clamp(dist / movesec, cfg.vmin, cfg.vmax);                 // mm/s：剛好在 movesec 內走完
  const rpm = clamp(Math.round(v / cfg.k), 1, cfg.rpmmax);           // 整數 rpm
  const how = `${v.toFixed(1)}mm/s 約${Math.round(dist / v)}秒 停約${Math.round(cfg.interval - dist / v)}秒`;
  if (requestGoto(next, rpm, cfg.acc, "auto")) {
    autoCur = next;
    out("auto_target", "深度", Math.round(next), "rpm", rpm, why, how);
  }
}

// ------------------------------------------------------------------ 從 Max 來的訊息
const handlers = {
  stomach: () => reconnectTo("stomach.local", 5000),
  ip: (a, b, c, d) => { cfg.ip = [a, b, c, d].map((n) => Math.round(Number(n))).join("."); },
  useip: () => reconnectTo(cfg.ip, 5000),
  mock: () => {
    if (!(cfg.k > 0)) { cfg.k = MOCK_K; out("k", cfg.k); note(`模擬機台：k 先用 ${MOCK_K}（模擬網頁上的預設值）`); }
    reconnectTo(MOCK.host, MOCK.port);
  },
  host: (h, p) => reconnectTo(h, p || 5000),
  go: () => requestGoto(cfg.target, cfg.rpm, cfg.acc, "manual"),
  goto: (d, r, a) => requestGoto(d, r === undefined ? cfg.rpm : r, a === undefined ? cfg.acc : a, "manual"),
  nudge: (mm) => { if (pos === null) note("還沒有目前深度"); else requestGoto(pos + Number(mm), cfg.rpm, cfg.acc, "nudge"); },
  stop: () => {   // 不節流
    pending = null; send({ [KEY.cmd]: "stop" }); log("stop", "");
    if (autoOn) setAuto(0);
    note("已送停止");
  },
  reset: () => { send({ [KEY.cmd]: "reset" }); log("reset", ""); note("已送 reset"); },
  home: () => { send({ [KEY.cmd]: "home" }); log("home", ""); note("已送 home（限位回零尚未啟用）"); },
  auto: (v) => setAuto(v),
  keys: (s, p) => { cfg.statekey = String(s); cfg.poskey = String(p); note(`狀態欄位用 ${s}，深度欄位用 ${p}`); },
};
for (const name of ["rpm", "acc", "target", "interval", "pausemin", "pausemax", "bandmin", "bandmax", "stepmin", "stepmax", "vmin", "vmax", "rpmmax", "k", "data", "fake"]) {
  handlers[name] = (v) => {
    const n = Number(v);
    if (!Number.isFinite(n)) return;
    cfg[name] = n;
    if (name === "data") out("data", n);   // 滑桿旁的數字跟著顯示
    if (name === "interval" && autoOn) nextAt = Math.min(nextAt, Date.now() + n * 1000);
  };
}
maxAPI.addHandlers(handlers);

out("connected", 0); out("auto", 0);
connect();
out("ready", 1);   // patch 收到後把面板上的數字再送一次（node 還沒啟動時送的會被丟掉）
