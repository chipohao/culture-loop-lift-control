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
//   展覽模式（走法 C，2026-12-06 定案）：每「間隔」秒（預設 180）取一次主控指揮送來的破碎度（cl_conductor.js 的 state.eff，經 r cl_lift_eff 送進來），
//     破碎度越高吊件越高（深度越小）；範圍是安全範圍（v1.16 起，預設 100 到 1700 mm；之前是行程上限的 5% 到 95%），步伐是行程上限的 10% 到 25%，保留原本的隨機小步、拉回、碰邊折返（見 autoStep）。
//     速度兩種（speedmode）：0＝填滿間隔慢慢走（依距離算 rpm）；1＝固定 rpm（預設 100）走完就停，等下一步。上一段還在走就等它走完。
//     假數據（fake 1）只是測試選項，預設關。沒收到破碎度（例如單獨開這個視窗）時用滑桿的值。
//   開閉館（hours 0／1，主控的 cl_hours.js 送來）：閉館不論展覽模式有沒有開都先降到安全範圍最低點（v1.19，見下），到了再送 stop，
//     失敗每 2 秒重試、最多 60 秒，確認 moving:false 才算停下。開館時若展覽模式是閉館停掉的就重新打開，等機台回零、READY 才走第一步。
//   連線半斷偵測：連上之後 5 秒沒收到機台任何回應就斷開重連；連線 10 秒還沒連上也重來。連上幾秒就被斷、連續發生時，提示可能有另一個程式連著 5000。
//   連線位址、IP 欄與 k 存進 吊件設定.json（和這支 js 同一個資料夾；每台電腦各一份，不進 git，同步到 Mac mini 與隨身碟時排除），重開記得。
//     連本機模擬機台（mock）不存。
// v1.16（2026-12-08，展場現場）：
//   安全範圍（safelo、safehi，預設 100 到 1700 mm，現場量到頂 0、底 1750）：手動與自動的目標都夾在這個範圍與行程上限裡；展覽模式的範圍就是它（不再用行程百分比）。
//     安全範圍存進 吊件設定.json，Max 重開記得。
//   到達燈號（lamp、lampcolor、lamptext）：沒連上或回零中＝灰、移動中＝黃、已到達＝綠、停在半路＝橘、故障＝紅、停著沒有目標＝藍灰。bar 是位置條（1＝頂、0＝底）。
//   速度上限 256 rpm（紀柏豪 12/8 現場：256 rpm 沒問題，k 0.04089 時約 10.5 mm/s；穀米工程師原本說 8 mm/s，同日改）：所有 goto 的 rpm 不超過 256。手動預設 rpm 256、acc 135
//   歸零、到底部（12/8 紀柏豪）：goto 0 與 travel_max_mm，不受安全範圍限制（機台把 0 夾到 5 mm）；按了會關掉展覽模式
//     （12/8 現場試的 256 rpm 實測平均 9.9 mm/s、最快 11 mm/s，超過上限）。
//   展覽模式新增「快慢交替」（speedmode 2，預設）：不用固定間隔，一段走完停 4 到 15 秒就走下一段，幾乎一直在動；
//     速度跟著破碎度（0.6 到 7.6 mm/s，破碎度越高越快），離資料值很遠時用快的追上；每段至少 250 mm（12/10 開幕日紀柏豪「步伐可以大一點」：150→250，慢段上限行程 25%→35%、快段 35%→45%），
//     方向會延續，至少同方向走兩段才可能折返，不會短時間短距離來回。原本的 0（填滿間隔慢慢走）、1（固定 rpm）還在。
// v1.17（2026-12-09，紀柏豪：「rpm 不要超過 256，常態移動壓在 220 以下」、「Max 重開後展覽模式要恢復」）：
//   rpm：所有前往最多 256（RPM_CAP）；展覽模式（三種速度都算）最多 220（RPM_NORMAL，k 0.0393 時約 8.6 mm/s）；手動預設 220。
//     手動填 221 到 256 照送，填超過 256 壓到 256。
//   展覽模式記住開關（存進 吊件設定.json 的 auto）：有人按開、按關、按停止、按歸零或到底部才改；閉館自動停掉不算關。
//     Max 重開後 node 啟動時，存的是開著就等主控回覆現在開館還是閉館（liftask → hours），開館就恢復、閉館就等開館；
//     30 秒沒有回覆也恢復（之後收到閉館一樣會停）。恢復後照舊等連上、回零、READY 與新的破碎度才走第一步。
//   多開的吊件視窗：面板的預設值改成只顯示、不送出（patch 的 loadmess set），所以多開的那一個不會把預設值蓋進正在跑的這一份
//     （12/8 19:18 展覽模式被關掉、k 被改回預設就是這樣發生的）。
// v1.19（2026-12-09，紀柏豪：閉館時吊件「降到最低」再停。展場 18:00 閉館；18:10 馬達上方那一路電斷電（吊件控制板與 Jetson），隔天 09:50 復電；10:00 開館。
//   Mac mini 不斷電、Max 整晚開著，所以控制板每晚離線十幾個小時）：
//   閉館（hours 0，包含 Max 剛開時第一次判斷就是閉館）：展覽模式照舊暫停（不記成關），送 goto 到安全範圍的最低點（safehi，預設 1700 mm，
//     以行程上限夾住；走一般的安全範圍夾值，不用「到底部」），速度 RPM_NORMAL（220 rpm，約 8.6 mm/s，100 到 1700 約 3 分鐘）。
//     到了（READY、離目標 ARRIVE_MM 以內）才送 stop，照原本的方式重試、確認 moving:false。已經在最低點附近（20 mm 以內、沒在動）就不動，直接確認停止。
//   回零中先等回零完成再往下送（不打斷回零）。還不能送前往（沒連上、還沒收到狀態、沒回零）最多等 15 秒；
//     故障、安裝模式、前往被拒、停在半路、240 秒內沒到：退回原本的「送停止、重試、最多 60 秒確認」，寫紀錄與訊息。
//   下降途中收到開館（hours 1）：送停止、取消下降，照原本的開館流程恢復展覽模式。
//   閉館流程中有人按停止、歸零、到底部、前往、微調、重新回零 home 或打開展覽模式：照人的指令，閉館流程取消。
//   控制板整晚斷電：一直重連，同一個連線錯誤只記一次，連線逾時每 50 次記一行。閉館中（hours 0 之後、hours 1 之前，換缸日等 swapdone 也是）重新連上：
//     再走一次閉館下降（控制板開機會先回零到頂，回零完成再降到最低點）；展覽模式的記憶不動，開館（hours 1）才照一般流程恢復。
//     閉館中有人按過移動的鍵：短暫斷線（換 IP 之類）再連上不自己降；斷線超過 5 分鐘（REARM_MS，斷電重開）照樣降。
//   紀錄：hours close descend、close arrived、close at-bottom、close wait-homing、close wait、close fallback-stop、close cancelled、open descend-cancelled、
//     close reconnect、close reconnect skipped、close hand-hold；connect 那一行離線 1 分鐘以上會加 after N min offline。
// v1.23（2026-12-10 開幕日，紀柏豪：馬達那一路改成一直通電；控制板長期放在 install 模式，斷電復電後不會自己回零；
//   「Mac mini 必須收到馬達那裡來的心跳，心跳來了才可以繼續送，才不會出現意外」）：
//   心跳：送移動前要 1.5 秒內收過控制板回覆（紀柏豪：不用等 10 秒）。停止隨時可送。
//   斷線：排著還沒送出的目標清掉；沒連上時按的前往不留著。
//   安裝模式（install）：展覽模式與閉館降到最低點照常（原本 install 一律停手）。斷電後控制板沒回零（homed false），Max 不送移動，也不送回零。
//   展覽模式的一段沒走到目標就停、Max 沒送停止（現場有人按停）：展覽模式關掉並記住，等人重新打開。
// v1.24（2026-12-10）：回零機構待修，鎖住 home、reset、「歸零（到頂）」（見 HOMING_LOCKED）。
// v1.25（2026-12-16，紀柏豪：限位開關不修了，控制板展期都在 install 模式；斷電復電後控制板把當下位置當 0、homed 一直是 false）：
//   install 模式不看 homed，改看「位置有人確認過」（posTrusted）：現場或遠端的人確認控制板回報的位置和實際高度一致後送 trustpos <mm>
//   （數字要和控制板回報的差 20 mm 內才收），之後 Max 照常送移動。normal 模式照舊看 homed。
//   確認過的位置隨時存進 紀錄/吊件位置.json（每台電腦各一份）。重新連上時比對：控制板重開過（tx_frames 變小、或回報 0 而存的不是 0）、
//   或位置和存的對不上（有人從網頁動過），就取消確認、不送移動，等人再確認一次。回零 home、reset、歸零（到頂）照 v1.24 鎖著。
// v1.26（2026-12-16，Codex 檢查後補）：每次連線要先拿到一筆帶位置與 tx_frames 的 status、和存檔核對通過才送移動（posVerified）；
//   install 模式不再因為 homed:true 放行；取消確認一定寫進檔案（寫不進去每秒重試）；位置一下子跳 100 mm 以上也取消；trustpos 只收這次連線的新讀值。
// 只用 Node 內建模組，不必 npm install。

// v1.27（2026-12-16）：install 模式一律只送相對移動（jog_mm），實際深度由 Max 記在 紀錄/吊件位置.json。
//   控制板斷電重開後回報從 0 算，Max 用存檔接續（重開前正在走時，用轉速與之後還有電的時間估走到哪）；trustpos <mm> 可以隨時改成現場量到的深度。
//   上下限由 Max 用安全範圍把關；一段最多 500 mm，長的分段接續；方向和預期相反超過 30 mm 就送停止、停手。
//   查狀態改每 1 秒一次；連上後用 TCP 問一次 diag（控制板開機多久），不再有任何來源走 HTTP。
const maxAPI = require("max-api");
const net = require("net");
const fs = require("fs");
const path = require("path");
const os = require("os");

const KEY = { cmd: "cmd", depth: "depth_mm", rpm: "rpm", acc: "acc" };
const PROTO = 2;                     // 這版程式對應的協議版本（韌體 0.3.1）
const MIN_GOTO_MS = 2000;            // goto 最短間隔（穀米建議）
const DEADBAND_MM = 20;              // 差不到這麼多就不送（穀米建議）
const DEPTH_MIN = 5;                 // 深度下限；上限是 status 的 travel_max_mm
const RPM_MIN = 1, RPM_MAX = 600;    // 韌體接受的 rpm
const ACC_MAX = 255;
const K_DEFAULT = 0.0393;            // 每 1 rpm 幾 mm/s（指南：300 rpm 約 11.8 mm/s）。12/8 展場四趟往下的長距離（256、300 rpm，495 到 1736 mm）
                                     // 等速段位置對時間回歸：0.03917、0.03919、0.0393、0.03947，就用 0.0393。往上走較慢（256 rpm 只有約 6.6 mm/s），不拿來算 k
const MOCK = { host: "127.0.0.1", port: 5050 }; // 本機模擬機台（吊件模擬/模擬機台網頁.py）
const STALE_MS = 5000;               // 連上之後多久沒收到任何回應就當成半斷、重連
// 心跳（v1.23，12/10 紀柏豪：「Mac mini 必須收到馬達那裡來的心跳，心跳來了才可以繼續送」）：每 0.5 秒輪詢 status，控制板的回覆就是心跳。
// 送移動（goto）前：HB_FRESH_MS 內收過回覆，而且回覆已經連續 HB_STEADY_MS 沒有中斷（剛連上、斷一下又回來都要重新等）。停止不受限制
const HB_FRESH_MS = 2500;            // v1.27：查狀態改每 1 秒一次，心跳新鮮度跟著放寬
const POLL_MS = Number(process.env.CL_LIFT_POLL_MS) || 1000;   // 查狀態（兼心跳）的間隔。韌體 5 秒沒收到指令才算心跳斷
const HB_STEADY_MS = process.env.CL_LIFT_HB_STEADY_MS !== undefined ? Number(process.env.CL_LIFT_HB_STEADY_MS) : 0;   // 12/10 紀柏豪：不要等 10 秒，1.5 秒內收過心跳就送（環境變數只給離線測試）
// 回零機構待修（v1.24，12/10 紀柏豪）：回零靠到頂時撞到的限位才停，那個東西被捲進馬達，回零會一直回捲、停不下來。
// 穀米修好前鎖住三個會讓吊件往頂端走的入口：home、reset（清完故障控制板會自己回零）、「歸零（到頂）」。修好後把這行改成 false。
const HOMING_LOCKED = !process.env.CL_LIFT_HOMING_UNLOCK;   // 環境變數只給離線測試
const LOCK_NOTE = "回零機構待修，已停用：沒有送出（穀米修好後再打開）";
const SHORT_MM = 30;                 // 展覽模式的一段停下時離目標超過這麼多、又不是 Max 送的停止：當成現場有人按停，展覽模式關掉（v1.23）
const CONNECT_MS = 10000;            // 連線多久還沒連上就放棄這一次、重來
const KICK_MS = 5000;                // 連上不到這麼久就被機台斷掉，算「被踢」一次
const STOP_RETRY_MS = 2000, STOP_GIVEUP_MS = 60000;   // 閉館的 stop：每 2 秒重試，最多 60 秒
const CLOSE_DESCEND_MS = 240000;     // 閉館降到最低點：最多等這麼久（220 rpm 從 100 到 1700 約 186 秒），沒到就改送停止（v1.19）
const CLOSE_WAIT_MS = 15000;         // 閉館時還不能送前往（沒連上、還沒收到狀態、沒回零）：最多等這麼久，再改送停止（v1.19）
const EFF_FRESH_MS = 60000;          // 破碎度多久沒更新就當成沒收到（指揮每 10 秒送一次）
const RESET_CONFIRM_MS = 5000;       // reset 要在這段時間內按第二次
const SETTINGS = path.join(__dirname, "吊件設定.json");   // 每台電腦各一份
const ARRIVE_MM = 10;                // 停下時離目標這麼近就算到達（燈號變綠）
const RPM_CAP = 256;                // 最快 rpm（紀柏豪 12/8 現場：256 rpm 沒問題；12/9：不要超過 256）。手動最多到這裡
const RPM_NORMAL = 220;             // 常態移動的上限（紀柏豪 12/9：「常態移動壓在 220 以下」）：展覽模式最快到這裡，手動預設也是 220
const RESTORE_WAIT_MS = 30000;      // Max 重開後恢復展覽模式：最多等主控回覆開閉館這麼久
// 快慢交替（speedmode 2）：每段距離、速度、走完後停多久
const AUTO2 = { stepmin: 250, stepmaxPct: 35, fastmaxPct: 45, vslow: 0.6, slowMaxSec: 240, pausemin: 4, pausemax: 15, farPct: 40, flipProb: 0.3 };
if (process.env.CL_LIFT_AUTO2_PAUSE) AUTO2.pausemin = AUTO2.pausemax = Number(process.env.CL_LIFT_AUTO2_PAUSE);   // 只給離線測試縮短等待

const cfg = {
  host: "192.168.0.5", port: 5000, ip: "192.168.0.5",   // 展場控制板（12/8 現場）；吊件設定.json 有存就用存的
  rpm: RPM_NORMAL, acc: 135, target: 500,
  safelo: 100, safehi: 1700, // 安全範圍 mm：手動與自動的目標都夾在這裡（再以行程上限夾住）
  interval: 180, pausemin: 10, pausemax: 30,   // 填滿模式：每段走完到下一個目標之間，大約停這麼久（秒，隨機）
  steplo: 10, stephi: 25,    // 步伐：行程上限的百分比
  speedmode: 2,              // 0＝填滿間隔慢慢走；1＝固定 rpm 走完就停；2＝快慢交替（v1.16 預設）
  fixrpm: 100,               // 固定 rpm 模式的轉速
  vmin: 0.4, vmax: 10,       // 填滿模式的速度範圍 mm/s（vmin 0.4 約 10 rpm：不會把最小步伐撐大，見 autoStep；rpm 另外不超過 RPM_CAP）
  rpmmax: RPM_NORMAL,        // 填滿模式算出來的 rpm 不超過這個（另外不超過 RPM_NORMAL）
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
let autoWant = Number(saved.auto) === 1 ? 1 : 0;   // 有人要展覽模式開著嗎（存檔讀回；閉館自動停掉不改這個）
let savedSafe = false;   // 存檔有安全範圍（12/9：展期範圍 800 到 1700，Max 重開後面板重送的預設值不能蓋掉）
if (Number.isFinite(Number(saved.safelo)) && Number.isFinite(Number(saved.safehi)) && Number(saved.safehi) > Number(saved.safelo)) {
  cfg.safelo = Number(saved.safelo); cfg.safehi = Number(saved.safehi); savedSafe = true;
}
const startAt = Date.now();
function saveSettings(why) {
  if (cfg.host === MOCK.host && cfg.port === MOCK.port) return;   // 本機模擬機台只是測試，不存
  const s = { host: cfg.host, port: cfg.port, ip: cfg.ip, k: cfg.k, safelo: cfg.safelo, safehi: cfg.safehi, auto: autoWant, saved: new Date().toLocaleString("sv-SE"), why };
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

// ------------------------------------------------------------------ 位置確認（v1.25；v1.26 照 Codex 檢查補洞），install 模式用來代替 homed
// posTrusted：有人確認過（存檔）。posVerified：這一次連線已經拿到一筆帶位置與 tx_frames 的 status、和存檔核對通過。兩個都成立才送移動。
const POSFILE = path.join(__dirname, "紀錄", "吊件位置.json");
const TRUST_TOL_MM = 20, JUMP_MM = 100;
let posTrusted = false, posVerified = false, posSaved = null, lastFrames = null, lastP = null, posSavedAt = 0, posSavedKey = "", posDirty = false;
try { posSaved = JSON.parse(fs.readFileSync(POSFILE, "utf8")) || null; } catch (e) { posSaved = null; }
if (posSaved && posSaved.trusted === true && typeof posSaved.pos === "number" && Number.isFinite(posSaved.pos)) posTrusted = true;
// ---- 相對移動（v1.27，12/16 紀柏豪：install 模式一律只送相對移動，位置由 Max 記）
// 實際深度 pos ＝ 控制板回報的 pos_mm ＋ off。控制板斷電重開後回報從 0 起算，Max 用存檔的實際深度算出新的 off 接著走；
// 移動只送 jog_mm（一次最多 500 mm、停著才收、未回零時控制板不設上下限），上下限由 Max 用安全範圍把關。
// 這一段以下程式裡的 pos、目標、安全範圍全部是實際深度；只有 checkPos 與存檔的 b 是控制板的原始讀值。
const REL = () => st.mode === "install";
const JOG_MAX_MM = 500, JOG_RPM_MAX = 400, WRONG_MM = 30, BOOT_TOL_S = 30, PHYS_MAX_MM = 2000;
let off = posSaved && typeof posSaved.off === "number" && Number.isFinite(posSaved.off) ? posSaved.off : 0;
let bootEpoch = null, diagAt = 0, relGoal = null, relSub = null, relFrom = null, resumed = posSaved && posSaved.resumed ? String(posSaved.resumed) : "";
const osBoot = () => Math.round(Date.now() / 1000 - os.uptime());
function writePos(rec) {   // 回傳有沒有寫成功；失敗留著 posDirty，每秒重試
  try {
    fs.mkdirSync(path.dirname(POSFILE), { recursive: true }); fs.writeFileSync(POSFILE + ".tmp", JSON.stringify(rec) + "\n"); fs.renameSync(POSFILE + ".tmp", POSFILE);
    posSaved = rec; posDirty = false; return true;
  } catch (e) { posDirty = true; maxAPI.post("lift: 存位置失敗 " + e.message); return false; }
}
function savePos(force, p) {
  const at = typeof p === "number" ? p : pos;
  const moving = st.moving === true || st.state === "MOVING";
  const key = `${posTrusted}|${at === null ? "-" : Math.round(at)}|${moving}`, now = Date.now();
  if (!force && !posDirty && (key === posSavedKey ? now - posSavedAt < 10000 : now - posSavedAt < 1000)) return;
  if (posTrusted && (at === null || !posVerified)) return;   // 確認中的位置只存核對過的
  const rec = { trusted: posTrusted, pos: at === null ? null : Math.round(at * 10) / 10, moving, target: moving && relSub !== null ? relSub : st.target, frames: lastFrames, at: new Date().toLocaleString("sv-SE"), ms: now,
    b: lastP, off, rpm: moving && relSub !== null ? lastRpm : null, boot: bootEpoch, osBoot: osBoot(), resumed };   // v1.27：b 控制板原始讀值、off 換算、rpm 只記 Max 自己送的那一段、boot 控制板開機時間
  if (writePos(rec)) { posSavedKey = key; posSavedAt = now; }
}
setInterval(() => { if (posDirty) savePos(true); }, 1000);
// 狀態檔（v1.26）：每 5 秒寫一次，給 Mac Studio 的監看通知讀，監看就不必另外用 HTTP 去問控制板（控制板同時只適合一條連線）
const STATFILE = path.join(__dirname, "紀錄", "吊件狀態.json");
setInterval(() => {
  // 存檔當下正在走、之後連不上控制板：Mac mini 還開著（同一次開機）就持續記「到現在都還有電」，
  // 控制板重開後用這段時間估馬達自己又走了多遠（控制板當掉時驅動器會把那一段走完；整個展間斷電時 Mac mini 也斷，這個時間就停在斷電前）
  if (posSaved && posSaved.trusted === true && posSaved.moving === true && !(connected && posVerified) && typeof posSaved.osBoot === "number" && Math.abs(posSaved.osBoot - osBoot()) <= 20) {
    posSaved.aliveMs = Date.now(); writePos(posSaved);
  }
  try {
    const rec = { at: new Date().toLocaleString("sv-SE"), ms: Date.now(), connected, off, board: lastP, boot: bootEpoch, resumed, rx_ms_ago: lastRx ? Date.now() - lastRx : null, state: st.state, mode: st.mode, homed: st.homed,
      pos: pos === null ? null : Math.round(pos * 10) / 10, target: st.target, fault: st.fault || null, trusted: posTrusted, verified: posVerified, frames: lastFrames };
    fs.writeFileSync(STATFILE + ".tmp", JSON.stringify(rec) + "\n"); fs.renameSync(STATFILE + ".tmp", STATFILE);
  } catch (e) { /* 寫不進去不影響控制 */ }
}, 5000);
function untrust(why, p) {
  const was = posTrusted;
  posTrusted = false; posVerified = false; out("postrust", 0); relGoal = null;
  if (pending) { log("pending-dropped", "untrust " + JSON.stringify(pending)); pending = null; heldNote = ""; }
  if (was) { note("位置確認已取消：" + why + "。Max 不送移動，請現場確認實際高度後再確認位置"); log("trust", "off " + why); }
  savePos(true, p);   // 沒有位置也要把 trusted:false 寫進檔案
}
// 每筆 status 都看：tx_frames 變小（控制板重開）、位置一下子跳很遠（重開歸 0）就取消確認；這一次連線的第一筆完整 status 另外和存檔核對
function checkPos(obj) {
  const p = typeof obj[cfg.poskey] === "number" && Number.isFinite(obj[cfg.poskey]) ? obj[cfg.poskey] : null;
  const f = obj.comm && Number.isInteger(obj.comm.tx_frames) ? obj.comm.tx_frames : null;
  if (REL()) {   // v1.27 相對移動：p 是控制板原始讀值，實際深度是 p + off
    if (posTrusted && posVerified && f !== null && lastFrames !== null && f < lastFrames) untrust(`控制板重開過（tx_frames ${lastFrames} → ${f}）`, p === null ? undefined : p + off);
    if (posTrusted && posVerified && p !== null && lastP !== null && Math.abs(p - lastP) > JUMP_MM) untrust(`控制板的位置一下子從 ${lastP} 變成 ${p} mm（控制板重開或被改過）`, p + off);
    if (f !== null) lastFrames = f;
    if (p !== null) lastP = p;
    if (!posVerified && p !== null && f !== null && bootEpoch !== null) relDecide(p, obj);
    return;
  }
  if (posTrusted && f !== null && lastFrames !== null && f < lastFrames) untrust(`控制板重開過（tx_frames ${lastFrames} → ${f}）`, p);
  if (posTrusted && posVerified && p !== null && lastP !== null && Math.abs(p - lastP) > JUMP_MM) untrust(`位置一下子從 ${lastP} 變成 ${p} mm（控制板重開或被改過）`, p);
  if (posTrusted && !posVerified && p !== null && f !== null) {   // 缺位置或缺 tx_frames 的回覆不算核對，等下一筆
    const sv = posSaved || {}, sp = sv.pos, sf = Number.isInteger(sv.frames) ? sv.frames : null;
    let lo = sp, hi = sp;   // 存檔當下正在走：這次回報的位置要落在「存的位置到那一段的目標」之間（慢速的一段可以走好幾分鐘，不限時間）
    if (sv.moving && typeof sv.target === "number") { lo = Math.min(sp, sv.target); hi = Math.max(sp, sv.target); }
    if (typeof sp !== "number") untrust("存檔沒有位置", p);
    else if (sf === null) untrust("存檔沒有 tx_frames，無法判斷控制板有沒有重開過", p);
    else if (f < sf) untrust(`控制板重開過（tx_frames ${sf} → ${f}）`, p);
    else if (p < 1 && sp >= 1) untrust(`控制板回報 ${p} mm，上次存的是 ${sp} mm（控制板重開後位置歸 0）`, p);
    else if (p < lo - TRUST_TOL_MM || p > hi + TRUST_TOL_MM) untrust(`控制板回報 ${p} mm，和上次存的 ${sp} mm 對不上`, p);
    else { posVerified = true; log("trust", `verified pos ${p} saved ${sp}`); }
    out("postrust", posTrusted && posVerified ? 1 : 0);
  }
  if (f !== null) lastFrames = f;
  if (p !== null) lastP = p;
}
// 這一次連線第一筆完整的 status（有位置、tx_frames，也拿到控制板開機時間）：決定 off
function relDecide(p, obj) {
  const sv = posSaved || {};
  const done = (why, text) => { posTrusted = true; posVerified = true; out("postrust", 1); log("trust", why); if (text) note(text); savePos(true, p + off); };
  if (obj.homed === true) { off = 0; done(`homed: board ${p} is absolute`, ""); return; }   // 控制板說回零過：它的位置就是實際深度
  if (!posTrusted) return;                                                                  // 還沒有人確認過：等 trustpos
  if (typeof sv.pos !== "number" || !Number.isFinite(sv.pos)) { untrust("存檔沒有位置", p + off); return; }
  if (typeof sv.boot !== "number") { untrust("存檔沒有控制板的開機時間，無法判斷控制板有沒有重開過", p + off); return; }
  if (Math.abs(bootEpoch - sv.boot) <= BOOT_TOL_S) {   // 控制板沒重開：off 照舊（中間有人從網頁動過也沒關係，控制板的座標沒變）
    off = typeof sv.off === "number" && Number.isFinite(sv.off) ? sv.off : 0;
    done(`verified same-boot board ${p} off ${off} pos ${Math.round((p + off) * 10) / 10}`, ""); return;
  }
  // 控制板重開過：它從 0 重新算。重開前的實際深度用存檔估
  let est = sv.pos, how = "重開前停著";
  if (sv.moving === true) {
    if (typeof sv.target !== "number" || !(sv.rpm > 0)) { untrust("控制板重開過，重開前吊件正在走、但不是 Max 送的移動，估不出停在哪", p); return; }
    const extra = (typeof sv.aliveMs === "number" && typeof sv.ms === "number" ? Math.max(0, sv.aliveMs - sv.ms) : 0) / 1000 + 2;   // 最後一次存檔之後還有電多久
    const d = sv.target - sv.pos, run = sv.rpm * (cfg.k > 0 ? cfg.k : K_DEFAULT) * extra;
    est = sv.pos + Math.sign(d) * Math.min(Math.abs(d), run);
    how = Math.abs(d) <= run ? `重開前正往 ${sv.target} mm 走，之後有電 ${Math.round(extra)} 秒，夠走完` : `重開前正往 ${sv.target} mm 走，之後有電 ${Math.round(extra)} 秒，估走到 ${Math.round(est)} mm`;
  }
  est = Math.round(est * 10) / 10;
  if (!(est >= 0 && est <= PHYS_MAX_MM)) { untrust(`控制板重開過，估出來的位置 ${est} mm 不合理`, p); return; }
  off = est;
  resumed = `${new Date().toLocaleString("sv-SE")} 控制板重開，用存檔接續：實際深度 ${Math.round((p + off) * 10) / 10} mm（${how}）`;
  done(`resumed after board reboot: saved ${sv.pos} est ${est} board ${p} off ${off} (${how})`, `控制板重開過（回報 ${p} mm）。${how}：實際深度當作 ${Math.round((p + off) * 10) / 10} mm，Max 接著走`);
}
// 可以送移動的「位置可信」：install 只看有人確認過、而且這次連線核對過；其他模式照舊看 homed
function homedOk() { return st.mode === "install" ? (posTrusted && posVerified) : st.homed === true; }

// ------------------------------------------------------------------ 連線
let sock = null, buf = "", connected = false, lastRx = 0, connectAt = 0, connectedAt = 0, selfClose = false, kicks = 0;
let hbSince = 0, lastStopAt = 0;   // 心跳連續不斷從什麼時候開始（0＝還沒有）、Max 最後一次送停止的時間（v1.23）
let offlineSince = Date.now(), offlineTries = 0, lastConnErr = "";   // 斷線的時間、連續連不上幾次、上一個連線錯誤（v1.19：控制板整晚斷電時紀錄不洗版）
let sentQ = [];   // 送出但還沒收到回應的指令名稱：機台一筆指令回一行，照順序對上（用來知道哪一行是 goto 的回應）
function where() { return (cfg.host === MOCK.host ? "本機模擬機台 " : "") + cfg.host + ":" + cfg.port; }
function connect() {
  buf = ""; sentQ = []; connectAt = Date.now(); selfClose = false;
  out("host", where());
  sock = net.createConnection({ host: cfg.host, port: cfg.port });
  sock.setEncoding("utf8");
  sock.on("connect", () => {
    const offMs = offlineSince ? Date.now() - offlineSince : 0, off = Math.round(offMs / 60000);   // 離線多久（控制板每晚 18:10 到隔天 09:50 斷電，v1.19）
    offlineSince = 0; offlineTries = 0; lastConnErr = "";
    connected = true; lastRx = connectedAt = Date.now(); hbSince = 0; out("connected", 1);
    posVerified = false; lastP = null; bootEpoch = null; diagAt = 0;   // 重新連上：等第一筆完整 status 和存的位置核對（v1.26）；v1.27 另外問控制板開機時間
    note(`已連上 ${cfg.host}:${cfg.port}` + (off >= 1 ? `（離線 ${off} 分鐘後）` : "")); log("connect", cfg.host + (off >= 1 ? ` after ${off} min offline` : ""));
    send({ [KEY.cmd]: "status" });
    // 閉館中重新連上（控制板早上復電、或閉館時段斷線又回來）：再降到最低點一次。展覽模式的記憶不動，開館（hours 1）才照一般流程恢復（v1.19）
    // 閉館中有人按過移動的鍵（handHold）：短暫斷線（換 IP 之類）再連上不自己降；斷線超過 REARM_MS（控制板斷電重開、會重新回零）就照樣再降
    if (closedHours && !closing && !autoOn) {
      if (handHold && offMs < REARM_MS) log("hours", `close reconnect skipped hand-hold offline ${Math.round(offMs / 1000)} s`);   // 紀錄的 detail 不放逗號
      else { handHold = false; log("hours", "close reconnect" + (off >= 1 ? ` after ${off} min` : "")); closeStart(); }
    }
  });
  sock.on("data", onData);
  sock.on("error", (e) => {   // 控制板整晚斷電：同一個錯誤不重複寫（和「還沒連上，重來」交替出現時紀錄會洗版，v1.19）
    if (connected || e.message !== lastConnErr) note("連線錯誤：" + e.message);
    lastConnErr = e.message;
  });
  sock.on("close", () => {
    const was = connected, lived = Date.now() - connectedAt;
    connected = false; sentQ = []; hbSince = 0; out("connected", 0);
    posVerified = false; lastP = null; bootEpoch = null; relGoal = null; relSub = null;   // 斷線：位置要重新核對才送移動（v1.26）
    if (pending) { log("pending-dropped", "disconnect " + JSON.stringify(pending)); pending = null; heldNote = ""; }   // 斷線前排著的目標不留到重連後（v1.23）
    // 斷線：清掉狀態與回零（重連後等第一筆 status），正在去的目標也不再當作參考
    if (st.state !== null) { st.state = null; out("state", "未連線"); }
    if (st.homed !== null) { st.homed = null; out("homed", 0); }
    if (st.moving !== null) { st.moving = null; out("moving", 0); }
    lastTarget = null;
    if (was) {
      offlineSince = Date.now();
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
  if (obj[KEY.cmd] === "stop") lastStopAt = Date.now();
  sentQ.push(obj[KEY.cmd]); if (sentQ.length > 50) sentQ.shift();
  return true;
}
setInterval(() => { send({ [KEY.cmd]: "status" }); if (connected && REL() && bootEpoch === null && Date.now() - diagAt > (diagAt ? 3000 : 0)) { diagAt = Date.now(); send({ [KEY.cmd]: "diag" }); } }, POLL_MS); // 輪詢狀態，兼心跳（v2 不必另外 ping）
// 半斷偵測：路由器斷一下、機台斷電沒送 FIN 時，socket 不一定馬上 close，畫面會一直顯示已連線。
setInterval(() => {
  if (!sock || sock.destroyed) return;
  const now = Date.now();
  if (connected && now - lastRx > STALE_MS) {
    note(`${Math.round((now - lastRx) / 1000)} 秒沒有收到機台回應，斷開重連`); log("stale", cfg.host);
    dropConn();                                     // close 事件會在 2 秒後重連
  } else if (!connected && now - connectAt > CONNECT_MS) {
    note(`${CONNECT_MS / 1000} 秒還沒連上 ${cfg.host}，重來`);
    offlineTries++;
    if (offlineTries === 1 || offlineTries % 50 === 0) log("connect-timeout", `${cfg.host} ${offlineTries}`);   // 整晚斷電時約 10 分鐘記一次（v1.19）
    dropConn();
  }
}, 1000);

// ------------------------------------------------------------------ 回應
let protoWarned = false, lastError = null;
function onData(d) {
  const now = Date.now();
  if (!hbSince || now - lastRx > HB_FRESH_MS) hbSince = now;   // 第一筆回覆，或中間斷過：心跳從這裡重新算
  lastRx = now;
  buf += d;
  let i;
  while ((i = buf.indexOf("\n")) >= 0) {
    const line = buf.slice(0, i).trim();   // 機台回 CRLF：trim 會去掉 \r
    buf = buf.slice(i + 1);
    if (!line) continue;
    const cmd = sentQ.length ? sentQ.shift() : "";
    let obj;
    try { obj = JSON.parse(line); } catch (e) { note("看不懂的回應：" + line.slice(0, 80)); continue; }
    if (!obj || typeof obj !== "object" || Array.isArray(obj)) { note("看不懂的回應：" + line.slice(0, 80)); continue; }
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
  if (typeof obj.uptime_s === "number") {   // diag 的回覆：控制板開機多久（v1.27，判斷它有沒有重開過）
    const first = bootEpoch === null;
    bootEpoch = Math.round(Date.now() / 1000 - obj.uptime_s);
    if (first) log("diag", `uptime ${obj.uptime_s} s reset ${obj.reset === undefined ? "" : String(obj.reset).replace(/,/g, " ")}`);
    return;
  }
  if (obj.proto !== undefined && obj.proto !== st.proto) { st.proto = obj.proto; out("proto", obj.proto); }
  if (obj.proto !== undefined && Number(obj.proto) !== PROTO && !protoWarned) {
    protoWarned = true; note(`協議版本不符：機台 proto=${obj.proto}，這版程式是 ${PROTO}（韌體 0.3.1）`); log("proto", line);
  }
  if (obj.fw !== undefined && String(obj.fw) !== st.fw) { st.fw = String(obj.fw); out("fw", st.fw); }
  if (typeof obj.mode === "string" && obj.mode !== st.mode) {
    st.mode = obj.mode; out("mode", obj.mode); log("mode", obj.mode);
    if (obj.mode !== "normal") note(`控制板是 ${obj.mode} 模式：不看回零，Max 只送相對移動、自己記實際深度；控制板斷電重開後用存檔接著走`);
  }
  if (obj.homed !== undefined && (obj.homed === true) !== st.homed) { st.homed = obj.homed === true; out("homed", st.homed ? 1 : 0); log("homed", st.homed); }
  checkPos(obj);   // 先比對位置可不可信，再更新狀態（v1.25、v1.26）；用控制板的原始讀值
  if (REL()) {     // v1.27：以下一律用實際深度
    if (typeof obj[cfg.poskey] === "number") obj[cfg.poskey] = Math.round((obj[cfg.poskey] + off) * 10) / 10;
    if (typeof obj.target_mm === "number") obj.target_mm += off;
  }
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
  if (err && cmd === "diag") { log("diag", "rejected " + err); }   // 不認得 diag 的機台（模擬機台）：不當成錯誤顯示
  else if (err) {
    const same = lastError && lastError.text === err && lastError.cmd === cmd;
    lastError = { text: err, cmd, at: Date.now() };
    out("error", err, `（${cmd || "指令"}，${hhmmss()}）`);
    if (!same) { log("error", `${cmd} ${line}`); if (HINT[err]) note(HINT[err]); }
  } else if ((cmd === "goto" || cmd === "jog_mm") && lastError) {
    lastError = null; out("error", "無");
  }
  if (cmd === "stop" && closing && closing.phase === "stop") closing.replied = true;
  const was = st.state;
  if (obj[cfg.statekey] !== undefined) setState(String(obj[cfg.statekey]));
  if (typeof obj[cfg.poskey] === "number") { setPos(obj[cfg.poskey]); if (posTrusted && posVerified) savePos(false); }
  // 相對移動走反了（v1.27）：離出發點往反方向超過 WRONG_MM 就送停止、取消位置確認
  if (REL() && relSub !== null && relFrom !== null && pos !== null && (pos - relFrom) * Math.sign(relSub - relFrom) < -WRONG_MM) {
    send({ [KEY.cmd]: "stop" }); log("stop", "rel wrong-way");
    const txt = `相對移動的方向和預期相反（從 ${Math.round(relFrom)} 要去 ${Math.round(relSub)}，現在 ${Math.round(pos)} mm）`;
    relSub = null; relGoal = null; untrust(txt, pos);
  }
  if (was === "MOVING" && st.state === "READY") {
    // 分段走（一次最多 500 mm）：這一小段到了就接下一段；半路停下、又不是 Max 送的停止，就當成現場有人按停，不接
    if (relGoal && relSub !== null && pos !== null && Math.abs(pos - relSub) > SHORT_MM && lastStopAt < lastGotoAt) relGoal = null;
    relSub = null;
    if (!relGoal) stoppedShort();
  }
  if (closing && closing.phase === "stop" && closing.replied && !isMoving(obj)) closeDone(true);
}
// 展覽模式的一段沒走到目標就停了，而且 Max 從送出這一段之後沒送過停止：當成現場有人按停（網頁、控制板），展覽模式關掉並記住，
// 等人重新打開（v1.23，12/10 17:02 到 17:03 現場三次按停、Max 幾秒後又送下一步）
function stoppedShort() {
  if (!autoOn || lastGotoWhy !== "auto" || lastTarget === null || pos === null) return;
  if (Math.abs(pos - lastTarget) <= SHORT_MM || lastStopAt >= lastGotoAt) return;
  const at = Math.round(pos);
  setAuto(0); pausedByHours = false; restoreAt = 0; clearTimeout(restoreTimer); rememberAuto(0);
  if (goal && !goal.arrivedAt) goal.stopped = "不是 Max 送的停止";
  note(`吊件停在 ${at} mm，沒走到 ${lastTarget} mm，Max 沒送停止：可能是現場有人按停。展覽模式已關，確認現場後再打開`);
  log("auto", `off stopped-short pos ${at} target ${lastTarget}`);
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
    if (autoOn) { setAuto(0); note(`狀態 ${s}，展覽模式已關`); }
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
  if (move.why === "auto" || move.why === "close") {
    // 展覽模式的段落不更新 k（審查 12/6 第 4 項：填滿模式常在 10 到 50 rpm，量不準）；閉館下降也不報 k，免得蓋掉閉館的訊息（v1.19）
  } else if (move.rpm > 0 && move.rpm < K_MIN_RPM) {
    note(`這段 rpm ${move.rpm} 太慢，量不準，k 不更新：量 k 請用 ${K_MIN_RPM} rpm 以上走遠一點`);
  } else if (move.rpm > 0 && plateau >= 2) {
    // 12/8 起只報、不改 k（紀柏豪：「程式預設的就用算出來最好的數值」）：用最快速度算的 k 受位置雜訊影響，
    // 同一天量到 0.026 到 0.0446，會把 k 帶偏。要改 k 在面板的 k 那格手動填（會存進 吊件設定.json）
    const kk = Math.round((peak / move.rpm) * 100000) / 100000;
    note(`這段用最快速度算是 k ${kk}，只供參考，k 維持 ${cfg.k}`);
  } else if (move.rpm > 0) {
    note("這段沒有維持在最高速，k 不更新：請走遠一點，或把 acc 調大");
  }
  move = null;
}

// 「歸零」「到底部」：不受安全範圍限制；展覽模式開著就先關掉，免得下一段又把吊件帶走
function edge(which) {
  if (which === "top" && HOMING_LOCKED) { note("歸零（到頂）：" + LOCK_NOTE); log("locked", "totop"); return; }
  if (which === "bottom" && !(st.travel > 0)) { note("還沒讀到行程上限 travel_max_mm，不知道底部在哪，沒送"); return; }
  closeByHand(which === "top" ? "歸零" : "到底部");
  if (autoOn) { setAuto(0); note("按了「" + (which === "top" ? "歸零" : "到底部") + "」：展覽模式已關"); }
  restoreAt = 0; clearTimeout(restoreTimer); pausedByHours = false; rememberAuto(0);
  requestGoto(which === "top" ? 0 : st.travel, cfg.rpm, cfg.acc, "edge");
}

// ------------------------------------------------------------------ goto（節流照穀米的建議）
const clamp = (v, lo, hi) => Math.min(hi, Math.max(lo, v));
function safeRange() {   // 目標可以去的範圍 mm：安全範圍再以行程上限夾住（沒讀到行程上限時只用安全範圍）
  const a = Math.max(DEPTH_MIN, Math.min(cfg.safelo, cfg.safehi)), b = Math.max(cfg.safelo, cfg.safehi);
  const hi = st.travel > 0 ? Math.min(b, st.travel) : b;
  return { lo: Math.min(a, hi), hi };
}
const clampRpm = (r) => clamp(Math.round(Number(r)) || RPM_MIN, RPM_MIN, RPM_MAX);
const clampAcc = (a) => clamp(Math.round(Number(a)) || 0, 0, ACC_MAX);
function rpmCap() { return clamp(RPM_CAP, RPM_MIN, RPM_MAX); }   // rpm 上限
function rpmCapFor(why) { return why === "auto" ? Math.min(RPM_NORMAL, rpmCap()) : rpmCap(); }   // 展覽模式壓在常態上限
function goRange(why) {   // 「歸零」「到底部」（why edge）不受安全範圍限制，只夾在機台可去的 5 mm 到行程上限；其他照安全範圍
  return why === "edge" ? { lo: DEPTH_MIN, hi: st.travel > 0 ? st.travel : DEPTH_MIN } : safeRange();
}
function hbOk() { const now = Date.now(); return connected && hbSince > 0 && now - lastRx <= HB_FRESH_MS && now - hbSince >= HB_STEADY_MS; }
function canGoto() {   // 已連線、心跳穩定（v1.23）、READY 或 MOVING、已回零、讀到行程上限
  return hbOk() && (st.state === "READY" || st.state === "MOVING") && homedOk() && st.travel > 0;
}
function whyNot() {
  if (!connected) return "還沒連上機台";
  if (!hbOk()) {
    const now = Date.now();
    if (!hbSince || now - lastRx > HB_FRESH_MS) return `${((now - lastRx) / 1000).toFixed(1)} 秒沒收到控制板心跳`;
    return `等控制板心跳穩定（還要 ${Math.ceil((HB_STEADY_MS - (now - hbSince)) / 1000)} 秒）`;
  }
  if (st.state !== "READY" && st.state !== "MOVING") return st.state ? `機台狀態是 ${st.state}（要 READY）` : "還沒收到機台狀態";
  if (st.mode === "install" && !homedOk()) return posTrusted ? "install 模式：等這次連線的位置和存檔核對" : "install 模式：位置還沒有人確認（送 trustpos <目前 mm>），Max 不送移動";
  if (!homedOk()) return st.state === "READY" ? "控制板還沒回零（回零中被停止過）：等控制板自己回零完成，Max 不送回零" : "機台還沒回零完成（homed 不是 true）";
  if (!(st.travel > 0)) return "還沒讀到行程上限 travel_max_mm";
  return "";
}
let lastGotoAt = 0, lastTarget = null, lastRpm = 0, pending = null, pendingWhy = "", heldNote = "", lastGotoWhy = "";
function requestGoto(depth, rpm, acc, why) {
  const n = Number(depth);
  if (!Number.isFinite(n)) return false;
  if (st.state === "FAULT" || st.state === "LOCKOUT") {   // 故障中按的目標不留著：現場 reset（或從網頁 reset）回零後不會自己走（審查 12/6 第 2 項）
    note(`狀態是 ${st.state}，目標沒有送也沒有留著；排除故障、回到 READY 後再按`); return false;
  }
  if (!connected) { note("還沒連上機台，目標沒有送也沒有留著；連上後再按"); return false; }   // 斷線中的目標不留到重連後（v1.23）
  const sr = goRange(why);
  const d = Math.round(clamp(n, sr.lo, sr.hi));
  const ref = (st.state === "MOVING" || st.moving) && lastTarget !== null ? lastTarget : pos;
  if (canGoto() && ref !== null && Math.abs(d - ref) < DEADBAND_MM) { note(`和${ref === lastTarget ? "正在去的目標" : "目前位置"}差不到 ${DEADBAND_MM} mm，沒送`); return false; }
  let r = clampRpm(rpm);
  if (r > rpmCapFor(why)) {
    if (why !== "auto") note(`${r} rpm 超過上限 ${rpmCap()} rpm，改用 ${rpmCap()} rpm（平常用 ${RPM_NORMAL} 以下）`);
    r = rpmCapFor(why);
  }
  pending = { [KEY.cmd]: "goto", [KEY.depth]: d, [KEY.rpm]: r, [KEY.acc]: clampAcc(acc) };
  pendingWhy = why; relGoal = null;
  if (!canGoto()) { heldNote = `${whyNot()}：目標 ${d} mm 先留著，可以走時再送`; note(heldNote); }
  flushGoto();
  return true;
}
// 相對移動（v1.27）：把留著的目標（實際深度）換成一段 jog_mm。一次最多 JOG_MAX_MM，剩下的由 relGoal 接著送
function relFlush(cont) {
  if (!pending || !canGoto() || pos === null) return;
  const now = Date.now(), moving = st.moving === true || st.state === "MOVING";
  if (moving) {   // jog_mm 只在停著時收：正在走就先送停止，停下後再送新的一段
    if (now - lastStopAt > 2000) { send({ [KEY.cmd]: "stop" }); log("stop", "rel retarget"); }
    return;
  }
  if (st.state !== "READY" || now - lastGotoAt < (cont ? 500 : MIN_GOTO_MS)) return;
  const sr = goRange(pendingWhy);
  const d = Math.round(clamp(pending[KEY.depth], sr.lo, sr.hi));
  const r = Math.max(RPM_MIN, Math.min(pending[KEY.rpm], rpmCapFor(pendingWhy), JOG_RPM_MAX));
  const delta = d - pos;
  if (Math.abs(delta) < 1) { pending = null; heldNote = ""; relGoal = null; return; }
  const j = Math.round(clamp(delta, -JOG_MAX_MM, JOG_MAX_MM) * 10) / 10;
  const cmd = { [KEY.cmd]: "jog_mm", mm: j, rpm: r };
  if (!send(cmd)) return;
  relFrom = pos; relSub = Math.round((pos + j) * 10) / 10;
  const tries = relGoal && relGoal.d === d ? relGoal.tries : 0;
  relGoal = Math.abs(d - relSub) >= 1 || tries > 0 ? { d, rpm: r, acc: pending[KEY.acc], why: pendingWhy, tries } : { d, rpm: r, acc: pending[KEY.acc], why: pendingWhy, tries: 0 };
  lastTarget = d; lastRpm = r; lastGotoAt = now; lastGotoWhy = pendingWhy;
  move = { t0: now, lastMoveAt: now, p0: pos, rpm: r, peak: 0, speeds: [], why: pendingWhy, sawMoving: false };
  if (!(goal && goal.mm === d && !goal.arrivedAt && cont)) goal = { mm: d, rpm: r, at: now, sawMoving: false, stopped: "", arrivedAt: 0 };
  if (pendingWhy === "close" && closing && closing.phase === "descend") { closing.sentAt = now; closing.target = d; }
  out("sent", ...words(clean(JSON.stringify(cmd)))); log("goto", `${pendingWhy} ${JSON.stringify(cmd)} from ${Math.round(pos)} to ${relSub} final ${d}`);
  if (heldNote && lastNote === heldNote) note(`留著的目標 ${d} mm 已送出`);
  heldNote = ""; pending = null;
  savePos(true);
}
// 分段接續：停著、還沒到最後的目標就送下一段；送了幾次都沒到就放棄（jog_mm 被拒、馬達沒動）
setInterval(() => {
  if (!relGoal || pending) return;
  if (!REL() || !connected || !homedOk()) { relGoal = null; return; }
  if (st.moving === true || st.state !== "READY" || pos === null) return;
  if (Date.now() - lastGotoAt < 500) return;
  if (Math.abs(relGoal.d - pos) < 3) { relGoal = null; return; }
  if (relGoal.tries >= 6) { note(`相對移動：送了 ${relGoal.tries + 1} 段還沒到 ${relGoal.d} mm（現在 ${Math.round(pos)} mm），先停手`); log("rel", `give-up ${relGoal.d} pos ${Math.round(pos)}`); relGoal = null; return; }
  relGoal.tries++;
  pending = { [KEY.cmd]: "goto", [KEY.depth]: relGoal.d, [KEY.rpm]: relGoal.rpm, [KEY.acc]: relGoal.acc }; pendingWhy = relGoal.why;
  relFlush(true);
}, 250);
function flushGoto() {
  if (pending && REL()) { relFlush(false); return; }
  if (!pending || !canGoto() || Date.now() - lastGotoAt < MIN_GOTO_MS) return;
  const sr = goRange(pendingWhy);
  pending[KEY.depth] = Math.round(clamp(pending[KEY.depth], sr.lo, sr.hi));   // 送之前再夾一次（行程上限、安全範圍可能改過）
  pending[KEY.rpm] = Math.min(pending[KEY.rpm], rpmCapFor(pendingWhy));
  if (!send(pending)) return;
  lastTarget = pending[KEY.depth]; lastRpm = pending[KEY.rpm]; lastGotoAt = Date.now(); lastGotoWhy = pendingWhy;
  move = pos !== null ? { t0: Date.now(), lastMoveAt: Date.now(), p0: pos, rpm: lastRpm, peak: 0, speeds: [], why: pendingWhy, sawMoving: false } : null;
  goal = { mm: lastTarget, rpm: lastRpm, at: Date.now(), sawMoving: false, stopped: "", arrivedAt: 0 };
  if (pendingWhy === "close" && closing && closing.phase === "descend") { closing.sentAt = Date.now(); closing.target = lastTarget; }   // 閉館下降的前往真的送出了（v1.19）
  out("sent", ...words(clean(JSON.stringify(pending)))); log("goto", `${pendingWhy} ${JSON.stringify(pending)}`);
  if (heldNote && lastNote === heldNote) note(`留著的目標 ${lastTarget} mm 已送出`);
  heldNote = ""; pending = null;
}
setInterval(flushGoto, 100);

// ------------------------------------------------------------------ 閉館（v1.19）：先降到安全範圍最低點，到了再送 stop
// 兩段：descend（送 goto 到最低點、等到達）→ stop（每 2 秒重試、最多 60 秒，確認 moving:false 才結束）。
// descend 沒辦法完成（故障、安裝模式、前往被拒、停在半路、等太久）就直接進 stop，訊息與紀錄寫原因（fallback-stop）。
let closing = null;
let closedHours = false;   // 閉館中（收到 hours 0 到 hours 1 之間，換缸日等 swapdone 也是）：控制板重新連上時再降到最低點（v1.19）
let handHold = false;      // 閉館中有人按過移動的鍵：短暫斷線再連上不自己降，斷線超過 REARM_MS 或下一次 hours 才解除
const REARM_MS = Number(process.env.CL_LIFT_REARM_MS) || 300000;
function closeStart() {
  closeCancel();
  closing = { phase: "descend", t0: Date.now(), target: null, requested: 0, sentAt: 0, sawMoving: false, lostAt: 0, homing: false,
    limit: Number(process.env.CL_LIFT_CLOSE_MS) || CLOSE_DESCEND_MS,     // 環境變數只給離線測試縮短
    wait: Number(process.env.CL_LIFT_CLOSE_WAIT_MS) || CLOSE_WAIT_MS };
  closing.timer = setInterval(closeTick, 250);
  closeTick();
}
function closeLowest() { return Math.round(safeRange().hi); }   // 安全範圍的最低點（深度最大）：safehi 再以行程上限夾住
function dropClosePending() { if (pending && pendingWhy === "close") { pending = null; heldNote = ""; } }
function closeTick() {
  const c = closing;
  if (!c || c.phase !== "descend") return;
  const now = Date.now();
  // 回零中不打斷（審查 12/6 第 1 項），回零完成後再往下送；240 秒從回零完成後才開始算。
  // 12/9 紀柏豪：回零只由控制板自己做。READY 但還沒回零（回零被停止過）也只等，不送停止，免得打斷控制板正要開始的回零；
  // 安裝模式（install）：v1.23 起照常降（12/10 控制板改長期放在 install，避免斷電復電後自己回零；穀米說 install 模式照樣接受指令）
  const unhomed = connected && st.state === "READY" && !homedOk() && (st.homed === false || st.mode === "install");
  if (st.state === "HOMING" || st.state === "INIT" || unhomed) {
    const tag = unhomed ? "close wait-unhomed" : "close wait-homing";
    const why = unhomed ? "控制板還沒回零，等它自己回零完成再降到最低點（不送停止）" : `機台在 ${st.state}（回零），不打斷，回零完成後再降到最低點`;
    if (c.homing !== tag) { c.homing = tag; note("閉館：" + why); log("hours", tag); }
    c.t0 = now; c.lostAt = 0; c.sentAt = 0; c.sawMoving = false;   // 回零後機台不記得之前的目標
    if (!(pending && pendingWhy === "close")) c.requested = 0;
    return;
  }
  if (now - c.t0 >= c.limit) { closeFallback(`${Math.round(c.limit / 1000)} 秒內沒到最低點${c.target !== null ? " " + c.target + " mm" : ""}`); return; }
  if (st.state === "FAULT" || st.state === "LOCKOUT") { closeFallback(`機台 ${st.state}`); return; }
  const w = whyNot() || (pos === null ? "還沒有目前深度" : "");
  if (w) {   // 還不能送前往（剛開 Max 還沒連上、短暫斷線、沒回零）：等一下，太久才改送停止
    if (!c.lostAt) { c.lostAt = now; note(`閉館：${w}，等一下再降到最低點（最多 ${Math.round(c.wait / 1000)} 秒）`); log("hours", "close wait " + w); }
    if (now - c.lostAt >= c.wait) closeFallback(w);
    return;
  }
  c.lostAt = 0;
  const moving = st.moving === true || st.state === "MOVING";
  if (c.sentAt) {   // 前往已經送出：等到達（READY、離目標 ARRIVE_MM 以內，和燈號的已到達一樣）
    if (lastError && (lastError.cmd === "goto" || lastError.cmd === "jog_mm") && lastError.at >= c.sentAt && !relGoal) { closeFallback("前往被拒：" + lastError.text); return; }
    if (moving) { c.sawMoving = true; return; }
    if (relGoal) return;   // 相對移動分段走：兩段之間停一下不算停在半路
    if (Math.abs(pos - c.target) <= ARRIVE_MM) {
      log("hours", `close arrived ${c.target} pos ${Math.round(pos)}`);
      closeStop("");
    } else if (c.sawMoving) closeFallback(`停在 ${Math.round(pos)} mm，沒到 ${c.target} mm`);
    return;
  }
  if (c.requested) { if (pending && pendingWhy === "close") return; c.requested = 0; }   // 排著等 2 秒節流；被清掉了就重新送
  const tgt = closeLowest(), near = (x) => x !== null && Math.abs(x - tgt) < DEADBAND_MM;
  if (!moving) {
    if (Math.abs(pos - tgt) <= DEADBAND_MM) {   // 已經在最低點附近：不動，直接確認停止
      c.target = tgt; log("hours", `close at-bottom ${tgt} pos ${Math.round(pos)}`);
      note(`閉館：吊件已在最低點附近（${Math.round(pos)} mm），不用動，送停止確認`);
      closeStop("");
      return;
    }
  } else if (near(lastTarget) && lastRpm >= RPM_NORMAL) return;   // 已經用常態速度往最低點走：等它停
  else if (!(lastTarget !== null && !near(lastTarget))) {
    if (Math.abs(pos - tgt) < DEADBAND_MM) return;   // 快到最低點、還在動：等它停
    lastTarget = null;   // 正在慢慢往最低點走（例如破碎度低時 0.6 mm/s），或不知道正在去哪：用 220 rpm 重送（和目前位置比，不和正在去的目標比）
  }
  const from = Math.round(pos);
  log("hours", `close descend ${tgt} rpm ${RPM_NORMAL} from ${from}`);
  if (!requestGoto(tgt, RPM_NORMAL, cfg.acc, "close")) { closeFallback(`前往 ${tgt} mm 沒送出`); return; }
  c.requested = now; if (!c.sentAt) c.target = tgt;
  const sec = Math.round(Math.abs(tgt - from) / (RPM_NORMAL * (cfg.k > 0 ? cfg.k : K_DEFAULT)));
  note(`閉館：降到安全範圍最低點 ${tgt} mm（${RPM_NORMAL} rpm，約 ${sec} 秒），到了再停`);
}
function closeFallback(reason) {   // 降不到最低點：退回原本的送停止、重試、最多 60 秒確認
  if (!closing) return;
  log("hours", "close fallback-stop " + reason);
  note(`閉館：${reason}，沒能降到最低點，改成送停止`);
  if (goal && !goal.arrivedAt) goal.stopped = "閉館停止";
  closeStop(reason);
}
function closeStop(reason) {   // 進入送停止：到了最低點（reason 空），或退回（reason 是原因）
  const c = closing;
  if (!c) return;
  clearInterval(c.timer); dropClosePending();
  Object.assign(c, { phase: "stop", t0: Date.now(), tries: 0, replied: false, why: "", homing: false, fallback: reason || "" });
  closeTry();
  if (closing === c) c.timer = setInterval(closeTry, STOP_RETRY_MS);
}
function closeTry() {
  if (!closing || closing.phase !== "stop") return;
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
  const at = pos === null ? "未知" : Math.round(pos), tail = pausedByHours ? "；開館時展覽模式會重新開始" : "";
  if (ok && !c.fallback) {
    note(`閉館：已降到安全範圍最低點，確認停下（深度 ${at} mm）` + tail);
    log("hours", "close stop-confirmed tries " + c.tries);
  } else if (ok) {
    note(`閉館：沒能降到最低點（${c.fallback}），已送停止，確認停下，吊件停在 ${at} mm` + tail);
    log("hours", "close stop-confirmed tries " + c.tries + " fallback");
  } else {
    note(`閉館：60 秒內沒能確認吊件停下（${c.why || "停止沒有回應"}，送了 ${c.tries} 次）。請現場確認，必要時切斷裝置電源`);
    log("hours", "close stop-unconfirmed tries " + c.tries + " " + c.why);
  }
}
function closeCancel() { if (closing) clearInterval(closing.timer); closing = null; }
function closeByHand(what) {   // 閉館流程中有人按了停止、歸零、到底部、前往、微調、home 或打開展覽模式：照人的指令，閉館流程取消（v1.19）
  if (closedHours && !handHold) { handHold = true; log("hours", "close hand-hold by " + what); }   // 閉館中有人動過：短暫斷線再連上時不自己降
  if (!closing) return;
  const ph = closing.phase;
  closeCancel(); dropClosePending();
  log("hours", `close cancelled ${ph} by ${what}`);
  note(`閉館的${ph === "descend" ? "下降" : "送停止"}已取消：有人按了${what}，照按的指令走`);
}

// ------------------------------------------------------------------ 展覽模式（走法 C）
let pausedByHours = false;   // 展覽模式是閉館時被停掉的（開館時重新打開）
let autoOn = false, autoTimer = null, nextAt = 0, autoCur = null, autoDir = 1, lastLeft = -1, prevWant = null, autoWait = "";
let eff = null, effAt = 0, effMissNoted = false;
let effWaitSince = 0, effWaitFrom = 0;   // 開館恢復展覽模式：等第一筆新的破碎度（最多 EFF_WAIT_MS），不用前一天的值
const EFF_WAIT_MS = 15000;
function setAuto(v) {
  autoOn = Number(v) ? true : false; effWaitSince = 0;
  out("auto", autoOn ? 1 : 0);
  clearInterval(autoTimer); autoTimer = null; lastLeft = -1; autoWait = "";
  if (autoOn && !(cfg.k > 0)) {
    autoOn = false; out("auto", 0);
    note("展覽模式要先有 k：在 ③ 量速度走一段，或在 k 那格手動填（預設 0.0393）");
    return;
  }
  if (autoOn) {
    autoCur = null; prevWant = null; nextAt = Date.now();
    autoTimer = setInterval(autoTick, 250);
    note(cfg.speedmode === 2 ? `展覽模式開始：快慢交替，一段走完停幾秒就走下一段（最快 ${RPM_NORMAL} rpm）`
      : `展覽模式開始，每 ${cfg.interval} 秒一個目標（${cfg.speedmode ? `固定 ${clampRpm(cfg.fixrpm)} rpm` : "填滿間隔慢慢走"}）`); log("auto", "on");
  } else { out("countdown", 0); log("auto", "off"); }
}
function rememberAuto(v) {   // 有人按開或關（含停止、歸零、到底部）才記；閉館停掉不記，開館要恢復
  v = v ? 1 : 0;
  if (v !== autoWant) { autoWant = v; saveSettings("auto"); log("auto-remember", v); }
}
let restoreAt = 0, restoreTimer = null;   // Max 重開後恢復展覽模式：等主控回覆開閉館（restoreAt 是開始等的時間）
function restoreAuto(how) {
  if (!restoreAt) return;
  restoreAt = 0; clearTimeout(restoreTimer); restoreTimer = null;
  if (how === "closed") {
    pausedByHours = true; log("auto", "restore closed-wait");
    note("Max 重開前展覽模式開著：現在閉館，開館時會自己開始");
    return;
  }
  setAuto(1); effWaitSince = Date.now(); effWaitFrom = effAt; log("auto", "restore " + how);
  note(how === "timeout" ? "Max 重開前展覽模式開著：30 秒沒收到開閉館，先恢復展覽模式（之後收到閉館一樣會停）"
    : "Max 重開前展覽模式開著，已恢復：等機台回零、READY 與新的破碎度才走第一步");
}
function autoBlock() {   // 現在不能走下一步的原因；空字串＝可以走
  const w = whyNot();
  if (w) return w;
  if (pos === null) return "還沒有目前深度";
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
  // 回零只由控制板自己做（12/9 紀柏豪）：READY 但還沒回零時 Max 不送 home，等控制板回零完成才走第一步
  if (b) { if (b !== autoWait) { autoWait = b; note("展覽模式等待：" + b); } return; }   // 不前進計時，等到可以走
  autoWait = "";
  if (cfg.speedmode === 2) { nextAt = Date.now() + 6000; autoStep2(); return; }   // 走完（看到 moving 轉 false）再排下一段，見下面
  nextAt = Date.now() + cfg.interval * 1000;
  autoStep();
}
// 快慢交替：看到這一段走完就排下一段（停 AUTO2.pausemin 到 pausemax 秒）
let auto2Moving = false, auto2Pause = 8, auto2Same = 0;
setInterval(() => {
  if (!autoOn || cfg.speedmode !== 2) { auto2Moving = false; return; }
  const moving = st.moving === true || st.state === "MOVING";
  if (moving) auto2Moving = true;
  else if (auto2Moving && !relGoal) { auto2Moving = false; nextAt = Date.now() + auto2Pause * 1000; }   // 相對移動分段走時，整段走完才算
}, 250);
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
// 範圍（安全範圍，mm）與步伐（行程上限的百分比）
function geometry() {
  const T = st.travel;
  const { lo, hi } = safeRange();
  const s1 = clamp(Math.min(cfg.steplo, cfg.stephi), 0, 100), s2 = clamp(Math.max(cfg.steplo, cfg.stephi), 0, 100);
  return { lo, hi, span: hi - lo, stepmin: T * s1 / 100, stepmax: T * s2 / 100 };
}
function showRange() {
  if (!(st.travel > 0)) { out("range", "還沒讀到行程上限"); return; }
  const g = geometry(), r = Math.round;
  out("range", `範圍 ${r(g.lo)} 到 ${r(g.hi)} mm（安全範圍 ${cfg.safelo} 到 ${cfg.safehi}），步伐 ${r(g.stepmin)} 到 ${r(g.stepmax)} mm（行程上限 ${st.travel}）`);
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
    rpm = clamp(Math.round(v / cfg.k), RPM_MIN, Math.min(cfg.rpmmax, RPM_NORMAL, RPM_MAX));
    const sec = dist / (rpm * cfg.k);
    how = `填滿 ${(rpm * cfg.k).toFixed(1)}mm/s 約${Math.round(sec)}秒`;
  } else {
    rpm = Math.min(clampRpm(cfg.fixrpm), RPM_NORMAL);
    const sec = dist / (rpm * cfg.k);
    how = `固定 ${(rpm * cfg.k).toFixed(1)}mm/s 約${Math.round(sec)}秒 走完等下一步`;
  }
  if (requestGoto(next, rpm, cfg.acc, "auto")) {
    autoCur = next;
    out("auto_target", data.src, Math.round(v01 * 100) / 100, "深度", Math.round(next), "rpm", rpm, why, how);
    log("auto-step", `${data.src} ${v01} want ${Math.round(want)} next ${Math.round(next)} rpm ${rpm} ${why}`);
  }
}
function autoStep2() {
  const T = st.travel, { lo, hi } = safeRange(), span = hi - lo;
  const stepmin = Math.min(AUTO2.stepmin, span / 2);
  if (span < 2 * DEADBAND_MM) { note("安全範圍太小，請放寬"); return; }
  const data = autoData(), v01 = clamp(data.v, 0, 1);
  const want = cfg.flip ? lo + v01 * span : hi - v01 * span;
  const cur = clamp(pos, lo, hi);
  const gap = want - cur;
  const prevW = prevWant; prevWant = want;
  const dataMoved = prevW === null || Math.abs(want - prevW) >= DEADBAND_MM;
  const far = Math.abs(gap) >= span * AUTO2.farPct / 100;
  let dir, why;
  if (far) { dir = Math.sign(gap); why = "追資料"; }
  else if (auto2Same >= 2 && Math.random() < AUTO2.flipProb) { dir = -autoDir; why = "折返"; }
  else if (dataMoved && Math.abs(gap) >= stepmin) { dir = Math.sign(gap); why = "跟資料"; }
  else { dir = autoDir; why = "延續"; }
  // 速度：破碎度越高越快（0.6 mm/s 到常態上限，指數曲線，正負 15% 隨機）；離資料很遠時用快的
  const vfast = RPM_NORMAL * (cfg.k > 0 ? cfg.k : K_DEFAULT);     // 最快一段＝常態上限 220 rpm（k 0.0393 時約 8.6 mm/s）
  let v = AUTO2.vslow * Math.pow(vfast / AUTO2.vslow, v01) * (0.85 + Math.random() * 0.3);
  if (far) v = Math.max(v, vfast * 0.8);
  v = clamp(v, AUTO2.vslow, vfast);
  const fast = v >= 3;
  // 距離：快的可以走遠一點；慢的不超過 slowMaxSec 秒；至少 stepmin
  const maxd = T * (fast ? AUTO2.fastmaxPct : AUTO2.stepmaxPct) / 100;
  let dist = dir === Math.sign(gap) && Math.abs(gap) >= stepmin && Math.abs(gap) <= maxd ? Math.abs(gap)
    : stepmin + Math.random() * Math.max(0, Math.min(maxd, fast ? maxd : v * AUTO2.slowMaxSec) - stepmin);
  dist = Math.max(dist, stepmin);
  let next = cur + dir * dist;
  if (next < lo || next > hi) {   // 碰邊：那一側剩不到 stepmin 就折返
    const room = dir > 0 ? hi - cur : cur - lo;
    if (room >= stepmin) next = clamp(next, lo, hi);
    else { dir = -dir; next = clamp(cur + dir * dist, lo, hi); why += " 碰邊折返"; }
  }
  auto2Same = dir === autoDir ? auto2Same + 1 : 1;
  autoDir = dir;
  const rpm = clamp(Math.round(v / cfg.k), RPM_MIN, RPM_NORMAL);
  const mmps = rpm * cfg.k, sec = Math.abs(next - pos) / mmps;
  auto2Pause = AUTO2.pausemin + Math.random() * (AUTO2.pausemax - AUTO2.pausemin);
  const how = `${fast ? "快" : "慢"} ${mmps.toFixed(1)}mm/s 約${Math.round(sec)}秒 走完停${Math.round(auto2Pause)}秒`;
  if (requestGoto(next, rpm, cfg.acc, "auto")) {
    autoCur = next;
    out("auto_target", data.src, Math.round(v01 * 100) / 100, "深度", Math.round(next), "rpm", rpm, why, how);
    log("auto-step", `${data.src} ${v01} want ${Math.round(want)} next ${Math.round(next)} rpm ${rpm} ${why} ${how}`);
  }
}
// ------------------------------------------------------------------ 燈號與位置條（v1.16）：每 0.25 秒算一次，有變才送
let goal = null;   // 最近一次送出的目標 { mm, rpm, at, sawMoving, stopped, arrivedAt }
const LAMP = { off: [0.62, 0.62, 0.62], moving: [0.98, 0.76, 0.12], arrived: [0.16, 0.68, 0.3], short: [0.95, 0.5, 0.1], fault: [0.85, 0.14, 0.1], idle: [0.5, 0.66, 0.84] };
let lampLast = "", barLast = null;
function hm(t) { return new Date(t).toLocaleTimeString("sv-SE").slice(0, 5); }
function lampNow() {
  const moving = st.moving === true || st.state === "MOVING";
  if (goal && moving) goal.sawMoving = true;
  if (!connected) return ["off", "沒連上機台"];
  if (st.state === "LOCKOUT") return ["fault", "LOCKOUT：要現場切電源重開"];
  if (st.state === "FAULT") return ["fault", "故障，已停下：請技術人員看進階頁"];
  if (st.state === "HOMING" || st.state === "INIT") return ["off", "回零中（往上走到頂），等它完成"];
  if (!st.state) return ["off", "等機台狀態"];
  if (moving) return ["moving", goal ? `移動中 → 目標 ${goal.mm} mm（${goal.rpm} rpm）` : "移動中"];
  if (!homedOk() && (st.homed === false || st.mode === "install")) return ["off", st.mode === "install" ? "等人確認位置（install 模式）" : "等控制板回零"];
  if (relGoal && goal) return ["moving", `移動中 → 目標 ${goal.mm} mm（${goal.rpm} rpm）`];
  if (goal && !goal.sawMoving && !goal.stopped && Date.now() - goal.at < 4000) return ["moving", `出發 → 目標 ${goal.mm} mm（${goal.rpm} rpm）`];
  if (goal && pos !== null && Math.abs(pos - goal.mm) <= ARRIVE_MM) {
    if (!goal.arrivedAt) { goal.arrivedAt = Date.now(); log("arrive", `${goal.mm} pos ${Math.round(pos)}`); }
    return ["arrived", `已到達 ${goal.mm} mm（${hm(goal.arrivedAt)}）`];
  }
  if (goal && pos !== null) return ["short", `停在 ${Math.round(pos)} mm，目標 ${goal.mm} mm 沒到` + (goal.stopped ? `（${goal.stopped}）` : "")];
  return ["idle", pos === null ? "停著" : `停著（${Math.round(pos)} mm），還沒有目標`];
}
setInterval(() => {
  const [k, t] = lampNow();
  if (k + t !== lampLast) {
    if (!lampLast.startsWith(k)) { out("lamp", Object.keys(LAMP).indexOf(k)); out("lampcolor", ...LAMP[k], 1); }
    out("lamptext", ...words(t)); lampLast = k + t;
  }
  const b = st.travel > 0 && pos !== null ? Math.round((1 - clamp(pos / st.travel, 0, 1)) * 1000) / 1000 : 0;
  if (b !== barLast) { out("bar", b); barLast = b; }
}, 250);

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
  go: () => { closeByHand("前往"); requestGoto(cfg.target, cfg.rpm, cfg.acc, "manual"); },
  goto: (d, r, a) => { closeByHand("前往"); requestGoto(d, r === undefined ? cfg.rpm : r, a === undefined ? cfg.acc : a, "manual"); },
  totop: () => edge("top"),         // v1.16（12/8 紀柏豪）：歸零＝到最頂端（goto 0；機台可去的最小是 5 mm，0 是限位開關，要碰到開關用 home）
  tobottom: () => edge("bottom"),   // 到底部＝行程上限 travel_max_mm（展場 1750）
  nudge: (mm) => { if (pos === null) note("還沒有目前深度"); else if (st.mode === "install" && !homedOk()) note("微調：位置還沒確認或還沒核對，沒送"); else { closeByHand("微調"); requestGoto(pos + Number(mm), cfg.rpm, cfg.acc, "nudge"); } },
  stop: () => {   // 不節流
    closeByHand("停止");
    pending = null; heldNote = ""; lastTarget = null; relGoal = null;
    if (goal && !goal.arrivedAt) goal.stopped = "按了停止";
    const sent = send({ [KEY.cmd]: "stop" }); log("stop", sent ? "" : "not-sent");
    if (autoOn) setAuto(0);
    restoreAt = 0; clearTimeout(restoreTimer); pausedByHours = false; rememberAuto(0);
    note(sent ? "已送停止" : "沒連上機台，停止沒有送出。吊件若還在動，請現場切斷裝置電源");
  },
  reset: () => {   // 只在 FAULT 時送，而且要 5 秒內按兩次（reset 後裝置會自己回零）
    if (HOMING_LOCKED) { note("清除故障 reset：" + LOCK_NOTE + "。故障請聯絡穀米"); log("locked", "reset"); return; }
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
    if (HOMING_LOCKED) { note("重新回零 home：" + LOCK_NOTE); log("locked", "home"); return; }
    if (connected && st.state && st.state !== "READY") { note(`home 只在 READY 時接受，現在是 ${st.state}，沒送`); return; }
    closeByHand("重新回零 home");
    const sent = send({ [KEY.cmd]: "home" }); log("home", sent ? "" : "not-sent");
    note(sent ? "已送 home：裝置會往上走到頂重新回零，完成後回到 READY" : "沒連上機台，home 沒有送出");
  },
  // 位置確認（v1.25；v1.27 改）：trustpos <mm>＝告訴 Max 吊件現在的實際深度；trustpos off＝取消
  trustpos: (v) => {
    if (v === "off") { untrust("有人取消"); return; }
    if (typeof v !== "number" || !Number.isFinite(v)) { note("位置確認：要送數字（控制板回報的 mm），沒收"); return; }
    if (!connected || !hbOk() || lastP === null || lastFrames === null) { note("位置確認：這次連線還沒收到控制板的位置，沒收"); return; }
    if (st.mode !== "install") { note(`位置確認只用在 install 模式，現在是 ${st.mode || "未知"}，沒收`); return; }
    if (st.state !== "READY" || st.moving !== false) { note("位置確認：吊件要停著（READY）才能確認"); return; }
    // v1.27：送來的數字是「現在的實際深度」，不必等於控制板回報的值（控制板重開後從 0 算），Max 記下兩者的差
    if (v < 0 || v > PHYS_MAX_MM) { note(`位置確認：${v} mm 不在 0 到 ${PHYS_MAX_MM} 之間，沒收`); return; }
    if (bootEpoch === null) { note("位置確認：還沒收到控制板的開機時間，等幾秒再送"); return; }
    if (pending) { log("pending-dropped", "trustpos " + JSON.stringify(pending)); pending = null; heldNote = ""; }   // 確認前排著的目標不留到確認後
    const oldOff = off; off = Math.round((v - lastP) * 10) / 10; relGoal = null; resumed = "";
    posTrusted = true; posVerified = true; out("postrust", 1); savePos(true, v);
    if (posDirty) { off = oldOff; posTrusted = false; posVerified = false; out("postrust", 0); note("位置確認：存檔寫不進去，沒收"); return; }
    setPos(v);
    note(`位置已確認：實際深度 ${v} mm（控制板回報 ${Math.round(lastP)} mm），Max 可以送移動`); log("trust", `on pos ${v} board ${Math.round(lastP)} off ${off}`);
  },
  auto: (v) => { if (Number(v)) closeByHand("展覽模式"); pausedByHours = false; restoreAt = 0; clearTimeout(restoreTimer); setAuto(v); rememberAuto(autoOn); },
  eff: (v) => {   // 主控指揮送來的破碎度（cl_conductor.js 每 10 秒經 cl_lift_eff 送一次）
    const n = Number(v);
    if (!Number.isFinite(n)) return;
    eff = Math.round(clamp(n, 0, 1) * 1000) / 1000; effAt = Date.now(); out("eff", eff);
  },
  // 開閉館：0＝閉館：不論展覽模式有沒有開都先降到安全範圍最低點，到了再送 stop（重試到確認停下）；展覽模式開著就記住、關掉（v1.19）
  //         1＝開館：下降途中就送停止、取消下降；若展覽模式是閉館時停掉的就重新打開（等回零、READY 才走第一步）
  hours: (v) => {
    if (restoreAt) restoreAuto(Number(v) ? "open" : "closed");   // Max 重開後第一次收到開閉館：決定要不要恢復展覽模式
    if (Number(v)) {
      closedHours = false; handHold = false;
      if (closing && closing.phase === "descend") {
        const c = closing; closeCancel(); dropClosePending();
        const moving = st.moving === true || st.state === "MOVING";
        if (c.sentAt && moving) {   // 正在往下走：送停止（回零中不會走到這裡：回零時 sentAt 已清掉）
          const sent = send({ [KEY.cmd]: "stop" }); log("stop", "hours open " + (sent ? "" : "not-sent"));
          if (goal && !goal.arrivedAt) goal.stopped = "開館，閉館下降取消";
        }
        log("hours", "open descend-cancelled");
      } else if (closing) { closeCancel(); log("hours", "open stop-retry-cancelled"); }
      if (pausedByHours) {
        pausedByHours = false; log("hours", "open auto-on"); setAuto(1);
        effWaitSince = Date.now(); effWaitFrom = effAt;
        note("開館：展覽模式重新開始，等機台回零、READY 與新的破碎度才走第一步");
      }
      else log("hours", "open");
    } else {
      if (autoOn) pausedByHours = true;
      if (autoOn) setAuto(0);
      if (!closedHours) handHold = false;   // 新的一次閉館：之前有人按過的不算
      closedHours = true;
      if (closing) { log("hours", "close again " + closing.phase); return; }   // 已經在閉館流程裡（例如 liftask 又回一次 hours 0）：照原本的走，不重來
      pending = null; heldNote = "";
      log("hours", "close" + (pausedByHours ? " auto-paused" : ""));
      closeStart();
    }
  },
  keys: (s, p) => { cfg.statekey = String(s); cfg.poskey = String(p); note(`狀態欄位用 ${s}，深度欄位用 ${p}`); },
};
const NUMS = ["rpm", "acc", "target", "interval", "pausemin", "pausemax", "safelo", "safehi", "steplo", "stephi", "speedmode", "fixrpm",
  "vmin", "vmax", "rpmmax", "k", "data", "fake", "flip"];
for (const name of NUMS) {
  handlers[name] = (v) => {
    let n = Number(v);
    if (!Number.isFinite(n)) return;
    if (name === "k" && !(n > 0) && cfg.k > 0 && Date.now() - startAt < 5000) return;   // 剛啟動時面板重送的 0 不蓋掉存檔讀回的 k
    if ((name === "safelo" || name === "safehi") && savedSafe && n !== cfg[name] && Date.now() - startAt < 5000) {   // 剛啟動時面板重送的預設值不蓋掉存檔（12/9）
      out(name, cfg[name]); return;
    }
    if (name === "rpm" || name === "fixrpm") n = clampRpm(n);
    if (name === "acc") n = clampAcc(n);
    const prev = cfg[name];
    cfg[name] = n;
    if (name === "k" && n > 0 && n !== prev) saveSettings("k");
    if ((name === "safelo" || name === "safehi") && n !== prev && Date.now() - startAt > 5000) saveSettings("safe");   // 剛啟動時面板重送的預設值不存
    if (name === "data") out("data", n);   // 滑桿旁的數字跟著顯示
    if (name === "interval" && autoOn) nextAt = Math.min(nextAt, Date.now() + n * 1000);
    if (name === "safelo" || name === "safehi") out(name, n);   // 面板數字跟著顯示（遠端改也看得到）
    if (["safelo", "safehi", "steplo", "stephi"].includes(name)) showRange();
  };
}
// 同一台電腦只讓一份 cl_lift.js 連機台（v1.15 上機核對 12/6 加）：Max 啟動時會還原上次開著的吊件視窗，
// 主控又照開館規則再開一個，兩份會搶控制板唯一的那條 TCP 連線、互相踢掉。先占本機 TCP 9161 當鎖，占不到的那份不連、不收指令、不更新面板。
// 離線測試在同一個 node 裡載入好幾份，設環境變數 CL_LIFT_NOLOCK=1 跳過。
const LOCK_PORT = 9161;
function start() {
  maxAPI.addHandlers(handlers);
  out("connected", 0); out("auto", 0); out("state", "未連線"); out("error", "無"); out("fault", "無");
  out("safelo", cfg.safelo); out("safehi", cfg.safehi);   // 存檔讀回的安全範圍先顯示在面板（12/9），ready 之後面板重送的就是這個值
  out("k", cfg.k);   // 存檔讀回的 k（沒有存檔就是預設 0.0393）先顯示在面板，ready 之後面板重送的就是這個值
  out("ip", ...cfg.ip.split(".").map(Number));   // IP 欄顯示 吊件設定.json 存的值
  showRange();
  if (saved.host) note(`讀到 吊件設定.json：連 ${cfg.host}:${cfg.port}，k = ${cfg.k}`);
  if (autoWant) {   // Max 重開前展覽模式開著：等主控回覆開閉館（ready 時 patch 會送 liftask）再恢復
    restoreAt = Date.now(); log("auto", "restore wait-hours");
    restoreTimer = setTimeout(() => restoreAuto("timeout"), Number(process.env.CL_LIFT_RESTORE_MS) || RESTORE_WAIT_MS);
    note("Max 重開前展覽模式開著：等主控回覆現在開館還是閉館，開館就恢復");
  }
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
