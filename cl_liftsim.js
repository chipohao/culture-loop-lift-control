// cl_liftsim.js：主控面板右上角「吊件模擬網頁」按鈕（v1.11，2026-11-28）與吊件控制視窗「開模擬網頁」按鈕（v1.12）用。node.script，平常不啟動。
// 吊件模擬/ 資料夾要和這支放在同一層。
//
// 按一下按鈕，面板送 script start，這支跑一次就結束：
//   1. 問 http://127.0.0.1:8750/ 有沒有回應。有，就是模擬機台已經在跑，直接到第 3 步。
//   2. 沒有回應：用 python3 啟動 吊件模擬/模擬機台網頁.py（加 --idle-exit 900），最多等 6 秒到它有回應。
//   3. 用預設瀏覽器打開 http://127.0.0.1:8750/。
// 每一步的結果送到左邊出口（status 一句話），面板按鈕旁邊那一行字會顯示。
//
// 模擬機台是另外一支程式，和主控的聲音沒有關係：這支結束、甚至主控關掉，它都繼續跑；
// 沒有人連線、網頁也關掉 15 分鐘後，它會自己結束（--idle-exit）。要立刻關掉，在終端機按 Ctrl-C 或用活動監視器。
// 模擬機台聽 TCP 5050（和 假機台.py 同一個埠），兩支同時只能跑一支。

const Max = require("max-api");
const http = require("http");
const fs = require("fs");
const path = require("path");
const { spawn, spawnSync } = require("child_process");

const PAGE = "http://127.0.0.1:8750/";
const SIM = path.join(__dirname, "吊件模擬", "模擬機台網頁.py");
const WIN = process.platform === "win32";
const PYTHONS = WIN ? ["py", "python", "python3"]   // Windows（沒測過）：靠 PATH 找
  : ["/usr/bin/python3", "/opt/homebrew/bin/python3", "/usr/local/bin/python3"];   // Max 啟動的程式 PATH 很短，所以把常見位置列出來
const IDLE_EXIT_S = 900;
const NO_BROWSER = process.env.CL_LIFTSIM_NO_BROWSER === "1";   // 由 cl_liftsim_bg.js 啟動時只啟動模擬機台，不開瀏覽器（「連本機模擬機台」按鈕用）
const WAIT_MS = 6000;

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

function say(text) {
  Max.post("吊件模擬：" + text);
  return Max.outlet("status", "吊件模擬：" + text).catch(() => {});
}

// 模擬機台有沒有在回應（只認它自己的 /state，回 200 而且是 JSON 才算）
function alive() {
  return new Promise((resolve) => {
    const req = http.get(PAGE + "state?since=999999999", { timeout: 700 }, (res) => {
      let body = "";
      res.setEncoding("utf8");
      res.on("data", (d) => { if (body.length < 4096) body += d; });
      res.on("end", () => resolve(res.statusCode === 200 && body.trim().startsWith("{") && body.includes('"state"')));
    });
    req.on("timeout", () => { req.destroy(); resolve(false); });
    req.on("error", () => resolve(false));
  });
}

async function main() {
  await say("檢查中");
  if (!(await alive())) {
    if (!fs.existsSync(SIM)) return say("找不到 吊件模擬/模擬機台網頁.py");
    // 檔案在不代表能用：沒裝 Command Line Tools 的 Mac，/usr/bin/python3 只是一個會跳出安裝視窗的替身。所以真的跑一次看看
    const works = (p) => { try { return (WIN || fs.existsSync(p)) && spawnSync(p, ["-c", "print(1)"], { timeout: 4000 }).status === 0; } catch (e) { return false; } };
    const py = PYTHONS.find(works);
    if (!py) return say(WIN ? "這台電腦找不到 python。請到 python.org 安裝後再按" : "這台電腦的 python3 不能用。請在終端機打 xcode-select --install 安裝後再按");
    await say("啟動中");
    let failed = "";
    const child = spawn(py, ["-B", SIM, "--idle-exit", String(IDLE_EXIT_S)], { cwd: path.dirname(SIM), detached: true, stdio: "ignore" });
    child.on("error", (e) => { failed = String(e && e.message ? e.message : e); });
    child.on("exit", (code) => { if (code) failed = "python3 結束，代碼 " + code; });
    child.unref();
    let up = false;
    for (let t = 0; t < WAIT_MS && !failed; t += 250) {
      await sleep(250);
      if (await alive()) { up = true; break; }
    }
    if (!up) return say("啟動失敗" + (failed ? "（" + failed + "）" : "") + "。5050 或 8750 埠可能被別的程式占用（例如 假機台.py）");
  }
  if (NO_BROWSER) return say("模擬機台在跑（要看吊件怎麼動，按「看模擬網頁」）");
  const opener = WIN ? spawn("cmd", ["/c", "start", "", PAGE], { detached: true, stdio: "ignore" })
    : spawn("/usr/bin/open", [PAGE], { detached: true, stdio: "ignore" });
  opener.on("error", () => {});
  opener.unref();
  return say("已在瀏覽器開啟 " + PAGE);
}

main().catch((e) => say("出錯：" + (e && e.message ? e.message : e))).then(() => sleep(300)).then(() => process.exit(0));
