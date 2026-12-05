#!/usr/bin/env python3
"""模擬機台網頁：沒有機台時，用瀏覽器看 Max 對吊件送了什麼、吊件走到哪裡。2026-11-28 建立，2026-12-05 改成穀米 v2（韌體 0.3.1、proto 2）。

最快的開法：主控面板右上角橘色的「吊件模擬網頁」按鈕（主控 v1.11 起）。它會啟動這支程式，再用瀏覽器打開網頁。
自己開：
    python3 模擬機台網頁.py                      # 然後用瀏覽器開 http://127.0.0.1:8750/
    python3 模擬機台網頁.py --time-scale 10      # 整台機器快 10 倍（測試用；真機 300 rpm 走 1 m 要約 85 秒）
    python3 模擬機台網頁.py --travel-max 1500    # 行程上限（status 的 travel_max_mm），預設 1200
    python3 模擬機台網頁.py --start-mm 800       # 開機時吊件在 800 mm，看得到上電回零
    python3 模擬機台網頁.py --host 0.0.0.0       # 讓同一個網路的另一台電腦也看得到網頁
    python3 模擬機台網頁.py --idle-exit 900      # 沒有 Max 連著、也沒有人開網頁 15 分鐘後自己結束（主控的按鈕用這個）

它同時做兩件事：
  1. 扮演機台：聽 TCP 5050（真機是 5000），一行一筆 JSON，回覆以 CRLF 結尾。
     指令、回應欄位、錯誤字串照穀米《機械胃升降裝置 Max/MSP 整合指南 v2（韌體 0.3.1）》：ping、status、goto（depth_mm、rpm、acc）、stop、home、reset。
     上電：網路未通 → INIT → HOMING（往上走到 0）→ READY。同時只服務一條 TCP 連線，新連線把舊的踢掉。斷線不會停，要 stop 才停。
     也收 HTTP POST /api（body 一筆 JSON），可以和 TCP 同時用，例如
         curl -m 5 -X POST http://127.0.0.1:8750/api -H "Content-Type: application/json" -d '{"cmd":"status"}'
  2. 開一個網頁（預設 http://127.0.0.1:8750/）：左邊是展場一角與吊件的線框（吊件跟著深度上下），中間是狀態、送訊檢查與模擬操作
     （斷電、上電、故障、鎖定、行程、速度），右邊是每一種指令最新的一筆（RX 是收到的，TX 是回的）與事件紀錄。
     模擬操作也可以用 POST /sim 送，測試程式用這個（見 00_說明.md）。

吊件的形狀讀同一個資料夾的 吊件線框.json（沒有這個檔就畫成方框）。尺寸與形狀的來源見 00_說明.md。

指南沒寫、這裡自己定的（真機以實測為準）：回零速度（預設 300 rpm）、上電到可用的時間（預設網路 2 秒、INIT 1 秒）、
HOMING 時送 goto 回哪個錯誤、回零中按 stop 之後的狀態、acc 在 100、150、220 以外的加速時間（線性內插）、斷電時連線是拒絕還是逾時。
只用 Python 內建模組，不用安裝任何東西。舊的 假機台.py（v1）也用 5050，兩支不能同時跑。
"""
import argparse, asyncio, collections, json, math, os, random, time

p = argparse.ArgumentParser()
p.add_argument("--port", type=int, default=5050, help="機台的 TCP 埠（真機是 5000；吊件控制的「連本機模擬機台」連 5050）")
p.add_argument("--web", type=int, default=8750, help="網頁的埠（也收 POST /api）")
p.add_argument("--host", default="127.0.0.1", help="聽哪個位址；0.0.0.0 讓別台電腦也連得到")
p.add_argument("--mmps-per-rpm", type=float, default=0.0393, help="k：每 1 rpm 幾 mm/s。整合指南 300 rpm ≈ 11.8 mm/s，約 0.0393（網頁上可以改）")
p.add_argument("--travel-max", type=int, default=1200, help="status 的 travel_max_mm（現場設定的行程上限，指南說可能只有 1 m 多）")
p.add_argument("--start-mm", type=float, default=0.0, help="開機時吊件在哪個深度（上電後會從這裡回零）")
p.add_argument("--time-scale", type=float, default=1.0, help="機台的時間快幾倍（移動、回零、開機都跟著快；測試用）")
p.add_argument("--boot-s", type=float, default=2.0, help="上電後幾秒網路才通（真機要幾分鐘；猜的）")
p.add_argument("--init-s", type=float, default=1.0, help="網路通了之後 INIT 幾秒才開始回零（猜的）")
p.add_argument("--home-rpm", type=int, default=300, help="回零的轉速（指南沒寫，猜 300）")
p.add_argument("--idle-exit", type=float, default=0, help="沒有 Max 連著、也沒有人開網頁，過幾秒自己結束（0＝不結束；主控面板的按鈕用 900）")
args = p.parse_args()
args.mmps_per_rpm = max(0.001, min(5.0, args.mmps_per_rpm))
args.time_scale = max(0.1, min(200.0, args.time_scale))

PROTO, FW = 2, "0.3.1"
DEPTH_MIN = 5.0                        # 指南：可用範圍 5 mm 到 travel_max_mm；0 是最頂端（上限位開關）
HARD_MAX = 3923                        # 指南回應範例的 hard_max_mm
MAX_LINE = 159                         # 指南：單筆指令不可超過 159 個字元，超過回 bad json
RPM_MIN, RPM_MAX, RPM_DEF = 1, 600, 300
ACC_MIN, ACC_MAX, ACC_DEF = 0, 255, 150
ACC_TABLE = [(100, 2.4), (150, 1.6), (220, 0.5)]   # 指南：300 rpm 時的加速時間（秒），減速相同
LOCKOUT_N, LOCKOUT_WIN = 3, 3600.0     # 指南：1 小時內故障 3 次進 LOCKOUT（這裡用機台時間算）
FAULTS = ["driver not responding", "driver comm lost", "motor stall", "move timeout",
          "homing failed", "homing timeout", "home cmd failed", "limit switch hit"]   # 指南的 fault 清單
INSTALL_CMDS = ("set", "set_mode", "jog_mm", "rescue", "comm_reset")              # 現場安裝人員用的，Max 不要送
GOTO_GAP_S, GOTO_DELTA_MM = 2.0, 20.0  # 整合指南建議 Max 端做到的節流


def clock():
    return time.strftime("%H:%M:%S")


def acc_seconds(acc):
    """acc 換成 300 rpm 時的加速時間（秒）。指南只給 100、150、220 三點，其他線性內插或外插；0 是不加速直接啟動。"""
    if acc <= 0:
        return 0.0
    pts = ACC_TABLE
    if acc <= pts[0][0]:
        (a0, t0), (a1, t1) = pts[0], pts[1]
    elif acc >= pts[-1][0]:
        (a0, t0), (a1, t1) = pts[-2], pts[-1]
    else:
        i = next(i for i in range(len(pts) - 1) if pts[i][0] <= acc <= pts[i + 1][0])
        (a0, t0), (a1, t1) = pts[i], pts[i + 1]
    return max(0.1, t0 + (t1 - t0) * (acc - a0) / (a1 - a0))


class Device:
    def __init__(self):
        self.k = args.mmps_per_rpm
        self.travel_max = max(50, min(HARD_MAX, args.travel_max))
        self.scale = args.time_scale
        self.simt = 0.0                            # 機台的時間（秒，乘過 --time-scale）
        self.log = collections.deque(maxlen=300)   # 網頁右邊那一欄：新的在最後
        self.seq = 0
        self.clients = 0
        self.counts = collections.Counter()
        self.recent = {"status": collections.deque(maxlen=64)}
        self.conn_t = None                         # 目前這條連線什麼時候連上的（算每秒幾次用）
        self.goto_last_t = self.goto_last_depth = None
        self.goto_min_gap = self.goto_min_delta = None
        self.goto_bad_gap = self.goto_bad_delta = 0
        self.goto_refused = 0                      # 被拒絕的 goto（not homed、not ready）：Max 端應該先看 state 與 homed
        self.latest = {}                           # 每一種指令最新的一筆：Max 送的原文與意思、機台回的原文與意思
        self.since = None                          # 上一筆 goto 之後：什麼時候、之後收到幾次 status
        self.move = None                           # 正在走的這一段：從哪裡、什麼時候開始
        self.last_move = None                      # 上一段走完的結果
        self.http_t = None                         # 上一次用 HTTP POST /api 送指令的時間
        self.seen = time.monotonic()               # 上一次有人來（Max 的訊息或網頁來讀）：給 --idle-exit 用
        self.pos, self.target, self.v = max(0.0, args.start_mm), 0.0, 0.0
        self.rpm, self.acc = 0, ACC_DEF
        self.mode, self.fault, self.homed = "normal", None, False
        self.fault_times = []
        self.state = "OFF"
        self.power_on()

    # ---------------------------------------------------------------- 紀錄
    def note(self, kind, text, raw="", warn=""):
        self.seq += 1
        self.log.append({"n": self.seq, "t": clock(), "kind": kind, "text": text, "raw": raw, "warn": warn})

    def set_state(self, s, why=""):
        if s == self.state:
            return
        self.note("state", f"{self.state} → {s}" + (f"（{why}）" if why else ""))
        self.state = s

    def net_up(self):                              # 網路通了沒（斷電、開機中連不上）
        return self.state not in ("OFF", "BOOT")

    # ---------------------------------------------------------------- 電源
    def power_off(self):
        if self.state == "OFF":
            return
        self.v, self.move = 0.0, None              # 蝸輪自鎖：斷電當下停住，高度保留
        self.target = self.pos
        self.goto_last_depth = None
        self.note("sim", f"斷電：停在 {self.pos:.0f} mm")
        self.set_state("OFF", "斷電")

    def power_on(self):
        if self.state != "OFF":
            return
        self.homed, self.fault, self.fault_times, self.mode = False, None, [], "normal"   # 斷電解除 LOCKOUT
        self.target, self.v, self.move, self.rpm = self.pos, 0.0, None, 0
        self.t_boot = self.simt
        self.note("sim", f"上電：吊件在 {self.pos:.0f} mm，網路通了之後回零")
        self.set_state("BOOT", "上電，網路未通")

    # ---------------------------------------------------------------- 給網頁看的：這一筆送了什麼、是什麼意思
    @staticmethod
    def explain_in(msg):
        if not isinstance(msg, dict):
            return "看不懂（不是一筆 JSON 物件）"
        c = msg.get("cmd")
        if c == "ping":
            return "確認連線，回目前狀態"
        if c == "status":
            return "問機台：現在什麼狀態、深度多少（也當心跳）"
        if c == "goto":
            return f"走到深度 {msg.get('depth_mm')!r} mm（0 是最頂端，往下為正），轉速 {msg.get('rpm')!r} rpm，加速度 {msg.get('acc')!r}（沒帶的用 300、150）"
        if c is None:
            return "沒有 cmd 欄位"
        return {"stop": "立刻減速停下；回零中則中斷回零", "reset": "清除 FAULT，之後自動回零",
                "home": "重新回零（只在 READY 時接受）"}.get(c if isinstance(c, str) else "", f"不認得的指令 {c!r}")

    @staticmethod
    def explain_out(r):
        t = f"狀態 {r.get('state')}，深度 {r.get('pos_mm')} mm，目標 {r.get('target_mm')} mm，homed {r.get('homed')}"
        t += "，收到了" if r.get("ok") else f"，不接受（{r.get('error')}）"
        if r.get("fault"):
            t += f"，故障原因 {r['fault']}"
        return t

    def exchange(self, raw, msg, reply):
        c = msg.get("cmd") if isinstance(msg, dict) else None
        k = c if c in ("ping", "status", "goto", "stop", "reset", "home") else "other"
        n = self.latest.get(k, {}).get("n", 0) + 1
        self.latest[k] = {"n": n, "t": clock(), "in": raw[:240], "in_zh": self.explain_in(msg),
                          "out": json.dumps(reply, ensure_ascii=False, separators=(",", ":")), "out_zh": self.explain_out(reply)}
        if c == "status" and self.since:
            self.since["status"] += 1
        if c == "goto":
            self.since = {"t": time.monotonic(), "status": 0}

    # ---------------------------------------------------------------- 機台的回應（欄位與順序照指南的回應範例）
    def status(self, error=None):
        r = {"ok": error is None}
        if error is not None:
            r["error"] = error
        moving = self.state in ("MOVING", "HOMING")
        r.update({"proto": PROTO, "fw": FW, "state": self.state, "mode": self.mode, "homed": self.homed,
                  "pos_mm": round(self.pos, 1), "target_mm": round(self.target, 1), "moving": moving,
                  "travel_max_mm": int(self.travel_max), "hard_max_mm": HARD_MAX, "setup": False, "locked": not moving,
                  "volt_mv": 23724 + random.randint(-40, 40), "rssi": -47 + random.randint(-2, 2), "fault": self.fault,
                  "comm": {"mock": True}})
        return r

    def a(self):                                   # 加速度 mm/s²；inf＝不加速直接到速度
        s = acc_seconds(self.acc)
        return math.inf if s <= 0 else RPM_DEF / s * self.k

    def brake_target(self):                        # 現在開始減速，會停在哪裡
        a = self.a()
        if not self.v or math.isinf(a):
            return self.pos
        return self.pos + math.copysign(self.v * self.v / (2 * a), self.v)

    def start_move(self, target, rpm, acc, homing=False):
        self.target, self.rpm, self.acc = target, rpm, acc
        self.move = {"from": self.pos, "t": self.simt, "peak": 0.0, "acc_s": None, "vmax": rpm * self.k}
        self.set_state("HOMING" if homing else "MOVING")

    def start_homing(self, why):
        self.homed = False
        self.note("home", f"回零：從 {self.pos:.0f} mm 往上走到 0（{why}）")
        self.start_move(0.0, args.home_rpm, ACC_DEF, homing=True)

    def add_fault(self, name, why="模擬"):
        self.v, self.move = 0.0, None
        self.target = self.pos
        self.goto_last_depth = None
        self.fault = name
        if name.startswith("homing") or name == "home cmd failed":
            self.homed = False
        self.fault_times = [t for t in self.fault_times if self.simt - t < LOCKOUT_WIN] + [self.simt]
        if len(self.fault_times) >= LOCKOUT_N:
            self.note("sim", f"故障：{name}（1 小時內第 {len(self.fault_times)} 次）", warn="進 LOCKOUT，只能斷電解除")
            self.set_state("LOCKOUT", why)
        else:
            self.note("sim", f"故障：{name}（1 小時內第 {len(self.fault_times)} 次）")
            self.set_state("FAULT", why)

    def step(self, dt):
        dt *= self.scale
        while dt > 1e-9:                           # 切成小步，--time-scale 調快時加減速還是算得準
            h = min(dt, 0.01)
            dt -= h
            self.simt += h
            self._step(h)

    def _step(self, h):
        if self.state == "BOOT" and self.simt - self.t_boot >= args.boot_s:
            self.t_init = self.simt
            self.set_state("INIT", "網路通了，與驅動器建立通訊")
        if self.state == "INIT" and self.simt - self.t_init >= args.init_s:
            self.start_homing("上電")
        if self.state not in ("MOVING", "HOMING"):
            return
        d = self.target - self.pos
        vmax, a = self.rpm * self.k, self.a()
        if math.isinf(a):
            self.v = math.copysign(min(vmax, abs(d) / h), d) if d else 0.0
        else:
            want = math.copysign(min(vmax, math.sqrt(2 * a * abs(d))), d) if d else 0.0
            self.v += max(-a * h, min(a * h, want - self.v))
        new = self.pos + self.v * h
        if self.move:
            self.move["peak"] = max(self.move["peak"], abs(self.v))
            if self.move["acc_s"] is None and abs(self.v) >= 0.99 * self.move["vmax"]:
                self.move["acc_s"] = self.simt - self.move["t"]
        crossed = d and self.v and (self.v > 0) == (d > 0) and (self.target - new) * d <= 0
        if abs(d) < 0.5 or crossed:
            self.arrive()
        else:
            self.pos = new

    def arrive(self):
        self.pos, self.v = self.target, 0.0
        if self.move:
            dist, sec = abs(self.pos - self.move["from"]), self.simt - self.move["t"]
            self.last_move = {"from": round(self.move["from"], 1), "to": round(self.pos, 1), "mm": round(dist, 1),
                              "sec": round(sec, 1), "avg": round(dist / sec, 1) if sec > 0.05 else 0.0,
                              "peak": round(self.move["peak"], 2),
                              "acc_s": None if self.move["acc_s"] is None else round(self.move["acc_s"], 2)}
            self.note("arrive", f"到位 {self.pos:.0f} mm・行程 {dist:.0f} mm・{sec:.1f} s・均 {self.last_move['avg']:g} mm/s")
        self.move = None
        if self.state == "HOMING":
            self.pos = self.target = 0.0
            self.homed = True
            self.set_state("READY", "回零完成")
        else:
            self.set_state("READY")

    def handle(self, msg, raw, via="TCP"):
        """一筆指令 → 回應（dict）。斷電時不會呼叫到這裡。"""
        now = time.monotonic()
        tag = "" if via == "TCP" else "（HTTP）"
        if via != "TCP":
            self.http_t = now
        if len(raw.encode("utf-8")) > MAX_LINE:
            self.counts["格式錯誤"] += 1
            self.note("bad", f"超過 {MAX_LINE} 字元（{len(raw.encode('utf-8'))}）" + tag, raw[:200], warn="bad json")
            return self.status("bad json")
        if not isinstance(msg, dict):
            self.counts["格式錯誤"] += 1
            self.note("bad", "不是 JSON 物件" + tag, raw[:200], warn="bad json")
            return self.status("bad json")
        cmd = msg.get("cmd")
        if cmd in ("ping", "status"):
            self.counts[cmd] += 1
            if cmd == "status":
                self.recent["status"].append(now)
            return self.status()
        if cmd == "goto":
            return self.goto(msg, raw, tag, now)
        if cmd == "stop":
            self.counts["stop"] += 1
            if self.state == "MOVING":
                self.target = self.brake_target()
                self.goto_last_depth = None            # 停下來了，上一個目標作廢
                self.note("stop", "stop　減速停止" + tag, raw)
            elif self.state == "HOMING":
                self.target = self.brake_target()
                self.move = None
                self.v = 0.0 if math.isinf(self.a()) else self.v
                self.note("stop", "stop　中斷回零：停下、homed 仍是 false，要送 home 才會再回零" + tag, raw, warn="回零中斷")
                self.state = "MOVING"                 # 先用 MOVING 減速到停，停下後是 READY（homed false）
            else:
                self.note("stop", f"stop　未在移動（{self.state}）" + tag, raw)
            return self.status()
        if cmd == "home":
            self.counts["home"] += 1
            if self.state == "READY":
                self.note("home", "home　接受" + tag, raw)
                self.start_homing("home 指令")
                return self.status()
            err = "busy" if self.state in ("MOVING", "HOMING") else "not ready"
            self.note("home", f"home　拒收：{self.state}" + tag, raw, warn=err)
            return self.status(err)
        if cmd == "reset":
            self.counts["reset"] += 1
            if self.state == "FAULT":
                self.note("reset", f"reset　清除故障（{self.fault}），自動回零" + tag, raw)
                self.fault = None
                self.start_homing("reset 之後")
                return self.status()
            if self.state == "LOCKOUT":
                self.note("reset", "reset　LOCKOUT 解不開" + tag, raw, warn="lockout: power cycle")
                return self.status("lockout: power cycle")
            self.note("reset", f"reset　沒有故障（{self.state}）" + tag, raw, warn="no fault")
            return self.status("no fault")
        if cmd in INSTALL_CMDS:
            self.counts["安裝指令"] += 1
            if cmd == "set_mode" and msg.get("mode") in ("normal", "install"):
                self.mode = msg["mode"]
                self.note("sim", f"set_mode {self.mode}" + tag, raw, warn="安裝指令，Max 不要送")
                return self.status()
            if self.mode != "install":
                self.note("bad", f"{cmd}　只在 install 模式" + tag, raw, warn="install mode only")
                return self.status("install mode only")
            if cmd == "set" and isinstance(msg.get("travel_max_mm"), (int, float)):
                self.travel_max = int(max(50, min(HARD_MAX, msg["travel_max_mm"])))
            self.note("sim", f"{cmd}（安裝指令，模擬機台只做 set travel_max_mm 與 set_mode）" + tag, raw, warn="安裝指令，Max 不要送")
            return self.status()
        self.counts["未知"] += 1
        self.note("bad", f"未知指令 {cmd!r}" + tag, raw, warn="unknown cmd")
        return self.status("unknown cmd")

    def goto(self, msg, raw, tag, now):
        self.counts["goto"] += 1

        def num(key, default):
            v = msg.get(key, default)
            if isinstance(v, bool) or not isinstance(v, (int, float)) or not math.isfinite(v):
                return default
            return v
        asked = msg.get("depth_mm")
        if isinstance(asked, bool) or not isinstance(asked, (int, float)) or not math.isfinite(asked):
            self.note("bad", "goto 沒帶 depth_mm（或不是數字）" + tag, raw, warn="depth_mm required")
            return self.status("depth_mm required")
        rpm = int(round(max(RPM_MIN, min(RPM_MAX, num("rpm", RPM_DEF)))))
        acc = int(round(max(ACC_MIN, min(ACC_MAX, num("acc", ACC_DEF)))))
        depth = max(DEPTH_MIN, min(float(self.travel_max), float(asked)))
        warn = []
        if depth != asked:
            warn.append(f"深度 {asked:g} 超出 {DEPTH_MIN:g} 到 {self.travel_max}，夾成 {depth:g}")
        for key, lo, hi in (("rpm", RPM_MIN, RPM_MAX), ("acc", ACC_MIN, ACC_MAX)):
            if key in msg and not (isinstance(msg[key], (int, float)) and lo <= msg[key] <= hi):
                warn.append(f"{key} {msg[key]!r} 不在 {lo} 到 {hi}，用 {rpm if key == 'rpm' else acc}")
        if self.goto_last_t is not None:               # 節流的檢查：和上一筆 goto 比
            gap = now - self.goto_last_t
            self.goto_min_gap = gap if self.goto_min_gap is None else min(self.goto_min_gap, gap)
            if gap < GOTO_GAP_S - 0.05:
                self.goto_bad_gap += 1; warn.append(f"間隔 {gap:.1f} s，小於 {GOTO_GAP_S:g} s")
            if self.goto_last_depth is not None:       # 上一個目標還有效才比（按過停止、故障、斷電之後不比）
                delta = abs(depth - self.goto_last_depth)
                self.goto_min_delta = delta if self.goto_min_delta is None else min(self.goto_min_delta, delta)
                if delta < GOTO_DELTA_MM:
                    self.goto_bad_delta += 1; warn.append(f"位移 {delta:.0f} mm，小於 {GOTO_DELTA_MM:g} mm")
        self.goto_last_t = now
        line = f"goto {depth:.0f} mm　rpm {rpm}　acc {acc}{tag}"
        err = None
        if not self.homed and self.mode != "install":
            err = "not homed"
        elif self.state not in ("READY", "MOVING"):
            err = "not ready"
        if err:
            self.goto_refused += 1
            self.note("goto", line, raw, warn="；".join(warn + [f"拒收：{err}（{self.state}）"]))
            return self.status(err)
        turn = self.state == "MOVING" and self.v and (depth - self.pos) * self.v < 0
        self.goto_last_depth = depth
        self.start_move(depth, rpm, acc)               # 每一筆被接受的 goto 都重新起算（和 cl_lift.js 的算法一致）
        self.note("goto", line + ("　折返" if turn else ""), raw, warn="；".join(warn))
        return self.status()

    # ---------------------------------------------------------------- 網頁上的模擬操作（POST /sim）
    def sim(self, body):
        if not isinstance(body, dict):
            return {"ok": False}
        do = body.get("do")
        if do in ("power_off", "reboot"):
            self.power_off()
        if do in ("power_on", "reboot"):
            self.power_on()
        if do == "fault" and self.state not in ("OFF", "BOOT", "LOCKOUT"):   # 鎖定比故障嚴重，不會被故障蓋掉
            f = body.get("fault")
            self.add_fault(f if f in FAULTS else "motor stall")
        elif do == "lockout" and self.state not in ("OFF", "BOOT", "LOCKOUT"):
            self.v, self.move, self.target = 0.0, None, self.pos
            self.fault = self.fault or "motor stall"
            self.note("sim", "模擬：直接鎖定", warn="只能斷電解除")
            self.set_state("LOCKOUT", "模擬")
        elif do == "clear":
            self.log.clear(); self.counts.clear(); self.latest.clear(); self.since = None
            self.goto_last_t = self.goto_last_depth = self.goto_min_gap = self.goto_min_delta = None
            self.goto_bad_gap = self.goto_bad_delta = self.goto_refused = 0
            self.last_move = None
        if body.get("mode") in ("normal", "install"):
            self.mode = body["mode"]
            self.note("sim", f"模擬：mode {self.mode}")
        for key, lo, hi in (("mmps_per_rpm", 0.001, 5.0), ("travel_max_mm", 50, HARD_MAX), ("time_scale", 0.1, 200.0)):
            if key in body:
                try:
                    v = float(body[key])
                except (TypeError, ValueError):
                    continue
                if not lo <= v <= hi:
                    continue
                if key == "mmps_per_rpm":
                    self.k = v; self.note("sim", f"模擬：1 rpm = {v:g} mm/s")
                elif key == "travel_max_mm":
                    self.travel_max = int(v); self.note("sim", f"模擬：travel_max_mm = {int(v)}")
                else:
                    self.scale = v; self.note("sim", f"模擬：時間 × {v:g}")
        return {"ok": True}

    def rate(self, k):                              # 最近 5 秒平均每秒幾次（剛連上不到 5 秒就照連上的時間算）
        now = time.monotonic()
        w = 5.0 if self.conn_t is None else max(1.0, min(5.0, now - self.conn_t))
        return round(sum(1 for t in self.recent[k] if now - t <= w) / w, 1)

    def view(self, since=0):
        now = time.monotonic()
        return {"state": self.state, "pos": round(self.pos, 1), "target": round(self.target, 1), "v": round(self.v, 2),
                "rpm": self.rpm, "acc": self.acc, "fault": self.fault, "homed": self.homed, "mode": self.mode,
                "travel_max_mm": int(self.travel_max), "power": self.state != "OFF", "net": self.net_up(),
                "faults_1h": len([t for t in self.fault_times if self.simt - t < LOCKOUT_WIN]), "fault_list": FAULTS,
                "clients": self.clients, "time_scale": self.scale,
                "conn_age": None if self.conn_t is None or not self.clients else round(now - self.conn_t, 1),
                "http": self.http_t is not None and now - self.http_t <= 5.0,
                "counts": dict(self.counts), "status_rate": self.rate("status"),
                "goto_min_gap": None if self.goto_min_gap is None else round(self.goto_min_gap, 2),
                "goto_min_delta": None if self.goto_min_delta is None else round(self.goto_min_delta, 1),
                "goto_bad_gap": self.goto_bad_gap, "goto_bad_delta": self.goto_bad_delta, "goto_refused": self.goto_refused,
                "last_move": self.last_move, "mmps_per_rpm": self.k, "port": args.port, "seq": self.seq,
                "latest": self.latest,
                "since_goto": None if self.since is None else {"sec": round(now - self.since["t"]), "status": self.since["status"]},
                "log": [e for e in self.log if e["n"] > since][-120:]}


dev = Device()
HTTPW = set()            # 網頁那邊開著的連線：結束時一起關
WRITERS = set()          # 現有的 TCP 連線（同時只會有一條）：結束或斷電時要關掉（Python 3.12 起不關的話 Ctrl+C 結束不了）
TCP = None               # 機台的 TCP 伺服器：斷電、開機中關掉，網路通了才開


def close_tcp_clients():
    for w in list(WRITERS):
        try: w.close()
        except Exception: pass


async def sim_loop():
    global TCP
    last = time.monotonic()
    while True:
        await asyncio.sleep(0.02)
        now = time.monotonic()
        dev.step(now - last)
        last = now
        if dev.net_up() and TCP is None:
            try:
                TCP = await asyncio.start_server(tcp_client, args.host, args.port)
            except OSError as e:
                print(f"開不起來：TCP {args.port}：{e}", flush=True)
                os._exit(1)
        elif not dev.net_up() and TCP is not None:
            TCP.close(); TCP = None                # 斷電：不再接受連線（連的人會被拒絕）
            close_tcp_clients()
        if args.idle_exit > 0 and dev.clients == 0 and now - dev.seen > args.idle_exit:
            print(f"{args.idle_exit:g} 秒沒有人連線、沒有人看網頁，結束。", flush=True)
            os._exit(0)


def parse_line(raw):
    try:
        return json.loads(raw), True
    except ValueError:
        return None, False


def reply_for(raw, via):
    """解析一筆指令並回應。回 (msg, reply)。"""
    msg, good = parse_line(raw)
    try:
        if not good and len(raw.encode("utf-8")) <= MAX_LINE:
            dev.counts["格式錯誤"] += 1
            dev.note("bad", "不是 JSON" + ("" if via == "TCP" else "（HTTP）"), raw[:200], warn="bad json")
            reply = dev.status("bad json")
        else:
            reply = dev.handle(msg, raw, via=via)
    except Exception as e:                             # 意料之外的輸入：回一筆錯誤，連線留著
        dev.note("bad", f"處理不了：{type(e).__name__}", raw[:200], warn="bad json")
        reply = dev.status("bad json")
    try:
        dev.exchange(raw, msg, reply)
    except Exception:
        pass
    return msg, reply


async def tcp_client(reader, writer):
    if not dev.net_up():
        writer.close(); return
    peer = writer.get_extra_info("peername")
    if WRITERS:                                        # 同時只服務一條：新連線把舊連線踢掉
        dev.note("conn", "新連線進來，舊連線被踢掉", warn="同時只服務一條 TCP 連線")
        close_tcp_clients()
    WRITERS.add(writer)
    dev.clients = len(WRITERS)
    dev.seen = dev.conn_t = time.monotonic()
    dev.note("conn", f"連線 {peer[0] if peer else '?'}")
    try:
        while True:
            line = await reader.readline()
            if not line:
                break
            raw = line.decode("utf-8", "replace").rstrip("\r\n")
            if not raw.strip():
                continue
            dev.seen = time.monotonic()
            _, reply = reply_for(raw.strip(), "TCP")
            if writer.is_closing():
                break
            writer.write((json.dumps(reply, separators=(",", ":")) + "\r\n").encode())   # 指南：回覆以 CRLF 結尾
            await writer.drain()
    except (ConnectionError, asyncio.IncompleteReadError, ValueError):
        pass
    finally:
        WRITERS.discard(writer)
        dev.clients = len(WRITERS)
        dev.seen = time.monotonic()
        dev.note("conn", "斷線（吊件不會因此停下）")
        try:
            writer.close()
        except Exception:
            pass


# -------------------------------------------------------------------- 網頁（內建一個很小的 HTTP 伺服器）
async def http_client(reader, writer):
    HTTPW.add(writer)
    try:
        head = await asyncio.wait_for(reader.readuntil(b"\r\n\r\n"), 5)
        lines = head.decode("latin-1").split("\r\n")
        method, target = (lines[0].split(" ") + ["", ""])[:2]
        length = 0
        for h in lines[1:]:
            if h.lower().startswith("content-length:"):
                length = int(h.split(":", 1)[1].strip() or 0)
        body = await asyncio.wait_for(reader.readexactly(length), 5) if 0 < length <= 65536 else b""
        path_, _, query = target.partition("?")
        dev.seen = time.monotonic()
        code, ctype, out = 200, "application/json; charset=utf-8", b"{}"
        if method == "GET" and path_ == "/":
            ctype, out = "text/html; charset=utf-8", PAGE.encode("utf-8")
        elif method == "GET" and path_ == "/state":
            since = 0
            for kv in query.split("&"):
                if kv.startswith("since="):
                    try: since = int(kv[6:])
                    except ValueError: pass
            out = json.dumps(dev.view(since), ensure_ascii=False).encode("utf-8", "backslashreplace")
        elif method == "POST" and path_ == "/api":
            if not dev.net_up():                       # 斷電或開機中：不回應，直接斷（curl 會顯示 Empty reply）
                return
            _, reply = reply_for(body.decode("utf-8", "replace").strip(), "HTTP")
            out = json.dumps(reply, separators=(",", ":")).encode()
        elif method == "POST" and path_ == "/sim":
            try:
                reply = dev.sim(json.loads(body.decode("utf-8", "replace").strip() or "{}"))
            except ValueError:
                reply = {"ok": False}
            out = json.dumps(reply).encode()
        else:
            code, out = 404, b'{"error":"not found"}'
        writer.write((f"HTTP/1.1 {code} {'OK' if code == 200 else 'Not Found'}\r\nContent-Type: {ctype}\r\nContent-Length: {len(out)}\r\n"
                      "Cache-Control: no-store\r\nConnection: close\r\n\r\n").encode("latin-1") + out)
        await writer.drain()
    except (asyncio.TimeoutError, asyncio.IncompleteReadError, asyncio.LimitOverrunError, ConnectionError, ValueError):
        pass
    finally:
        HTTPW.discard(writer)
        try:
            writer.close()
        except Exception:
            pass


PAGE = r"""<!doctype html>
<html lang="zh-Hant-TW">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>吊件模擬機台</title>
<style>
  :root {
    --paper: #E7ECEF; --panel: #F6F8F9; --ink: #18222D; --mute: #5E6B78; --rule: #C3CCD3;
    --steel: #77838F; --ready: #1F7A54; --moving: #B36B00; --fault: #B8322A; --init: #5E6B78; --target: #1C6E9C;
    --num: "DIN Alternate", "DIN Condensed", "Bahnschrift", "Helvetica Neue", sans-serif;
    --body: "PingFang TC", "Noto Sans TC", "Microsoft JhengHei", sans-serif;
    --mono: "SF Mono", Menlo, Consolas, monospace;
  }
  * { box-sizing: border-box; }
  html, body { height: 100%; }
  body { margin: 0; background: var(--paper); color: var(--ink); font: 15px/1.5 var(--body); }
  header { display: flex; flex-wrap: wrap; align-items: baseline; gap: 6px 18px; padding: 14px 22px 10px; border-bottom: 2px solid var(--ink); }
  header h1 { margin: 0; font-size: 20px; font-weight: 600; letter-spacing: .04em; }
  header .sub { color: var(--mute); font-size: 13px; }
  header .pills { margin-left: auto; display: flex; gap: 8px; flex-wrap: wrap; }
  .pill { font-size: 13px; padding: 3px 11px; border: 1.5px solid var(--ink); border-radius: 3px; background: var(--panel); white-space: nowrap; }
  .pill.on { background: var(--ready); border-color: var(--ready); color: #fff; }
  .pill.bad { background: var(--fault); border-color: var(--fault); color: #fff; }
  main { display: grid; grid-template-columns: minmax(420px, 1.7fr) minmax(280px, .75fr) minmax(320px, 1fr); gap: 0; min-height: calc(100% - 62px); }
  section { padding: 16px 22px 22px; border-right: 1px solid var(--rule); min-width: 0; }
  section:last-child { border-right: 0; }
  h2 { margin: 0 0 10px; font-size: 13px; font-weight: 600; color: var(--mute); letter-spacing: .12em; }
  h2 small { font-weight: 400; font-size: 12px; letter-spacing: .02em; margin-left: 10px; }
  /* 左：展場一角與吊件的線框 */
  .viewwrap { position: relative; height: calc(100vh - 168px); min-height: 420px; border: 1px solid var(--rule); background: linear-gradient(#F1F4F6, #E2E8EC); }
  #view { width: 100%; height: 100%; display: block; cursor: grab; touch-action: none; }
  #view:active { cursor: grabbing; }
  .views { position: absolute; left: 8px; top: 8px; display: flex; gap: 6px; }
  .views button { font-size: 12.5px; padding: 3px 9px; background: rgba(246, 248, 249, .9); }
  .views button.on { background: var(--ink); color: #fff; }
  details.src { margin-top: 8px; color: var(--mute); font-size: 12.5px; }
  details.src summary { cursor: pointer; list-style: none; } details.src summary::-webkit-details-marker { display: none; }
  details.src dl { display: grid; grid-template-columns: auto 1fr; gap: 2px 14px; margin: 8px 0 0; }
  details.src dt { color: var(--ink); } details.src dd { margin: 0; font: 12.5px var(--body); color: var(--mute); }
  /* 中：讀數 */
  .state { font: 600 44px/1 var(--num); letter-spacing: .03em; margin: 2px 0 4px; }
  .state.READY { color: var(--ready); } .state.MOVING { color: var(--moving); }
  .state.FAULT, .state.LOCKOUT { color: var(--fault); } .state.INIT, .state.HOMING, .state.OFF, .state.BOOT { color: var(--init); }
  .ops select { font: 14px var(--body); padding: 5px 6px; border: 1.5px solid var(--ink); border-radius: 3px; background: #fff; color: var(--ink); max-width: 100%; }
  .statehint { color: var(--mute); font-size: 13px; min-height: 20px; }
  .depth { font: 600 92px/1 var(--num); margin: 18px 0 0; font-variant-numeric: tabular-nums; }
  .depth small { font-size: 26px; font-weight: 400; color: var(--mute); margin-left: 6px; }
  dl.read { display: grid; grid-template-columns: auto 1fr; gap: 4px 16px; margin: 16px 0 0; }
  dl.read dt { color: var(--mute); } dl.read dd { margin: 0; font-family: var(--num); font-size: 18px; font-variant-numeric: tabular-nums; }
  hr { border: 0; border-top: 1px solid var(--rule); margin: 18px 0 14px; }
  .check { display: grid; grid-template-columns: 20px auto 1fr auto; gap: 3px 12px; margin: 0; padding: 0; list-style: none; align-items: baseline; }
  .check .cv { font: 17px var(--num); font-variant-numeric: tabular-nums; } .check .cs { color: var(--mute); font-size: 13px; text-align: right; }
  .check li { display: contents; }
  .check .mark { font-family: var(--num); font-weight: 600; }
  .ok { color: var(--ready); } .no { color: var(--fault); } .na { color: var(--mute); }
  .ops { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 4px; }
  button { font: 14px var(--body); color: var(--ink); background: var(--panel); border: 1.5px solid var(--ink); border-radius: 3px; padding: 6px 12px; cursor: pointer; }
  button:hover { background: #fff; } button:focus-visible, input:focus-visible { outline: 3px solid var(--target); outline-offset: 2px; }
  button.danger { border-color: var(--fault); color: var(--fault); }
  label.speed { display: flex; align-items: center; gap: 8px; margin-top: 12px; color: var(--mute); font-size: 13px; flex-wrap: wrap; }
  label.speed input { width: 84px; font: 16px var(--num); padding: 4px 6px; border: 1.5px solid var(--ink); border-radius: 3px; background: #fff; color: var(--ink); }
  .foot { color: var(--mute); font-size: 12.5px; margin-top: 16px; }
  /* 右：收到的指令 */
  #log { list-style: none; margin: 0; padding: 0; height: calc(100vh - 520px); min-height: 220px; overflow: auto; border-top: 1px solid var(--rule); }
  #log li { padding: 7px 0 6px; border-bottom: 1px solid var(--rule); display: grid; grid-template-columns: 70px 1fr; gap: 0 8px; }
  #log time { font-family: var(--num); color: var(--mute); font-variant-numeric: tabular-nums; }
  #log .raw { grid-column: 2; font: 12px/1.45 var(--mono); color: var(--mute); word-break: break-all; }
  #log .warn { grid-column: 2; color: var(--fault); font-size: 13px; }
  #log li.k-goto .what { font-weight: 600; } #log li.k-stop .what { font-weight: 600; color: var(--fault); }
  #log li.k-state .what, #log li.k-conn .what, #log li.k-sim .what { color: var(--mute); }
  #log li.k-arrive .what { color: var(--ready); }
  #kinds { list-style: none; margin: 0 0 18px; padding: 0; border-top: 1px solid var(--rule); }
  #kinds li { display: grid; grid-template-columns: 62px 1fr; gap: 1px 10px; padding: 8px 6px 7px; border-bottom: 1px solid var(--rule); transition: background .5s ease-out; }
  #kinds li.hit { background: #FFF3C4; transition: none; }
  #kinds .name { font: 600 17px var(--num); grid-row: span 2; }
  #kinds .name small { display: block; font: 400 12px var(--body); color: var(--mute); margin-top: 2px; }
  #kinds .line { font: 12px/1.5 var(--mono); overflow-wrap: anywhere; }
  #kinds .line b { font: 600 11px var(--mono); margin-right: 8px; color: var(--mute); }
  #kinds .line.back { color: var(--target); }
  #kinds li.none .line { color: var(--mute); font-family: var(--body); }
  .between { margin: 12px 0 0; padding: 6px 10px; background: var(--panel); border-left: 3px solid var(--target); font: 15px var(--num); font-variant-numeric: tabular-nums; }
  @media (prefers-reduced-motion: reduce) { #kinds li { transition: none; } }
  .counts { display: flex; flex-wrap: wrap; gap: 4px 16px; color: var(--mute); font-size: 13px; margin: 0 0 8px; }
  .counts b { font: 600 15px var(--num); color: var(--ink); margin-left: 4px; }
  .empty { color: var(--mute); padding: 18px 0; }
  #offline { display: none; background: var(--fault); color: #fff; padding: 8px 22px; }
  @media (max-width: 1040px) { main { grid-template-columns: 1fr; } section { border-right: 0; border-bottom: 1px solid var(--rule); } .viewwrap { height: 420px; min-height: 0; } #log { height: auto; max-height: 60vh; min-height: 0; } .depth { font-size: 68px; } }
</style>
</head>
<body>
<div id="offline">模擬程式無回應。回主控按「吊件模擬網頁」，或重跑 python3 模擬機台網頁.py</div>
<header>
  <h1>吊件模擬機台</h1>
  <span class="sub">模擬，非實機　韌體 0.3.1、proto 2　TCP <span id="port">5050</span>（真機 5000）</span>
  <div class="pills"><span class="pill" id="pConn">Max 未連線</span><span class="pill" id="pPower">上電</span></div>
</header>
<main>
  <section aria-label="展場與吊件">
    <h2>展場<small>拖曳旋轉・滾輪縮放</small></h2>
    <div class="viewwrap">
      <canvas id="view" role="img" aria-label="第 3 展間入口旁的牆角、四支喇叭與吊件的線框圖，吊件的高度跟著 Max 送的深度移動"></canvas>
      <div class="views"><button data-view="iso" class="on">全景</button><button data-view="near">吊件</button><button data-view="front">正面</button><button data-view="side">側面</button><button data-view="top">俯視</button></div>
    </div>
    <details class="src">
      <summary>實線：有依據　虛線：估計、未確認　<u>依據</u></summary>
      <dl>
        <dt>天花 8.1 m</dt><dd>主辦 9/29</dd>
        <dt>範圍寬 4,031、門 2,311 × 2,020</dt><dd>主辦 11/23</dd>
        <dt>範圍深約 7.5 m</dt><dd>估計</dd>
        <dt>捲揚、鋼架的位置與高度</dt><dd>未確認</dd>
        <dt>喇叭、吊件的平面位置</dt><dd>11/26 提案</dd>
        <dt>最低離地 80 cm</dt><dd>穀米 v2 指南 12/4</dd>
        <dt>行程 travel_max_mm</dt><dd>現場設定，可能只有約 1 m 多（v2 指南）；這裡可調</dd>
        <dt>框架、缸</dt><dd>穀米 11/3 模型</dd>
        <dt>外膜</dt><dd>11/15 概念算圖</dd>
        <dt>深度 0</dt><dd>最頂端（上限位開關，v2 指南）；離地高度＝0.8 m＋行程，示意</dd>
      </dl>
    </details>
  </section>
  <section aria-label="機台狀態">
    <h2>狀態</h2>
    <div class="state" id="state">INIT</div>
    <div class="statehint" id="hint"></div>
    <div class="depth"><span id="pos">0</span><small>mm</small></div>
    <dl class="read">
      <dt>homed、mode</dt><dd id="homed">未收到</dd>
      <dt>目標</dt><dd id="target">0 mm</dd>
      <dt>速度</dt><dd id="v">0 mm/s</dd>
      <dt>rpm、acc</dt><dd id="rpmacc">未收到</dd>
      <dt>上一段</dt><dd id="lastmove">無</dd>
    </dl>
    <hr>
    <h2>送訊檢查<small>實測｜規格</small></h2>
    <ul class="check">
      <li><span class="mark" id="c2m">·</span><span>status</span><span class="cv" id="c2"></span><span class="cs">1 到 2 /s</span></li>
      <li><span class="mark" id="c1m">·</span><span>goto 被拒</span><span class="cv" id="c1"></span><span class="cs">0</span></li>
      <li><span class="mark" id="c3m">·</span><span>goto 間隔</span><span class="cv" id="c3"></span><span class="cs">≥ 2 s</span></li>
      <li><span class="mark" id="c4m">·</span><span>goto 位移</span><span class="cv" id="c4"></span><span class="cs">≥ 20 mm</span></li>
    </ul>
    <p class="between" id="between">尚無 goto</p>
    <hr>
    <h2>模擬</h2>
    <div class="ops">
      <button class="danger" data-do="power_off">斷電</button>
      <button data-do="power_on">上電</button>
      <select id="fsel" title="故障原因（指南的 fault 清單）"></select>
      <button class="danger" data-do="fault">故障</button>
      <button class="danger" data-do="lockout">鎖定</button>
      <button data-do="clear">清除紀錄</button>
    </div>
    <label class="speed">1 rpm = <input id="k" type="number" min="0.001" max="5" step="any" title="0.001 到 5；真機約 0.0393"> mm/s <button id="kset">套用</button></label>
    <label class="speed">travel_max_mm <input id="tmax" type="number" min="50" max="3923" step="1" title="50 到 3923"> <button id="tset">套用</button></label>
    <p class="foot">斷電：吊件停在原處，連線斷掉、連不上。上電：網路通了先 INIT，再從原處往上回零。<br>故障：停下，reset 後自動回零。1 小時內第 3 次故障或按鎖定：LOCKOUT，只能斷電解除。<span id="fcount"></span></p>
  </section>
  <section aria-label="收到的指令">
    <h2>最新指令</h2>
    <ul id="kinds"></ul>
    <h2>事件<small>不含 ping、status</small></h2>
    <p class="counts" id="counts"></p>
    <ul id="log"><li class="empty" id="hint0">尚無資料。吊件控制按「連本機模擬機台」。</li></ul>
  </section>
</main>
<script>
(function () {
  var $ = function (id) { return document.getElementById(id); };
  var seen = 0, first = true, kTouched = false, tTouched = false;
  var HINT = { OFF: "斷電中・連不上", BOOT: "上電・網路還沒通", INIT: "開機中・不送 goto", HOMING: "回零中・不送 goto", READY: "待命", MOVING: "移動中", FAULT: "故障・現場確認後 reset", LOCKOUT: "鎖定・只能斷電重開" };
  // 每一種指令一列：名稱、用途、（true＝還沒收到就先不顯示）
  var KINDS = [["goto", "移動"], ["stop", "停止"], ["status", "1 到 2 /s"], ["ping", "確認連線", true], ["reset", "清故障", true], ["home", "回零", true], ["other", "其他", true]], rows = {};
  KINDS.forEach(function (k) { var li = document.createElement("li"); li.setAttribute("data-n", "-1"); rows[k[0]] = li; document.getElementById("kinds").appendChild(li); });
  var esc = function (s) { return String(s).replace(/[&<>"]/g, function (c) { return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]; }); };
  function mark(id, ok, text) { var m = $(id + "m"); m.textContent = ok === null ? "·" : ok ? "✓" : "✗"; m.className = "mark " + (ok === null ? "na" : ok ? "ok" : "no"); $(id).textContent = text; $(id).className = "cv" + (ok === false ? " no" : ""); }
  // ------------------------------------------------------------------ 線框 3D：展場一角與吊件
  // 單位公尺。x 沿入口牆（牆角是 0）、y 往上、z 往展間裡面。尺寸的來源寫在畫面下方；虛線＝估計或還沒確認。
  var ROOM = { zoneW: 4.031, zoneD: 7.5, ceil: 8.1, gapEnd: 7.146, doorA: 4.433, doorB: 6.744, doorH: 2.02, back: -1.2, wallX: 8.4, wallZ: 8.8 };
  var BODY = { x: 2.0, z: 3.4, low: 0.8 };                    // 吊件在平面上的位置（提案）；最深（travel_max_mm）離地 0.8 m（v2 指南）
  var FR = { x0: -0.344, x1: 0.346, z0: -0.32, z1: 0.32, y0: -0.03, y1: 0.72 };   // 3030 鋁擠型框架的外框（原點在缸的中心、底板底面）
  var SPK = [["SP1", 0.12, 2.6, 0.75], ["SP2", 3.70, 2.6, 0.12], ["SP3", 3.85, 1.8, 7.20], ["SP4", 0.12, 2.6, 7.20]];
  var COL = { ink: "#18222D", mute: "#5E6B78", rule: "#B9C3CB", steel: "#77838F", zone: "#B55A18", spk: "#23305A", target: "#1C6E9C", moving: "#B36B00", fault: "#B8322A", mem: "#B4551A", memd: "#7A3410" };
  var cv = $("view"), g2 = cv.getContext("2d"), DPR = Math.max(1, Math.min(2, window.devicePixelRatio || 1));
  // 每個視角：水平角、仰角、距離。near 是貼近吊件、鏡頭跟著它上下
  var VIEWS = { iso: [0.98, 0.34, 17.5], near: [0.85, 0.16, 3.7], front: [0.0, 0.05, 18], side: [1.5708, 0.05, 18], top: [0.0, 1.5, 20] };
  var HOME = [2.4, 3.5, 3.6], follow = false;
  var cam = { yaw: VIEWS.iso[0], pitch: VIEWS.iso[1], dist: VIEWS.iso[2], t: HOME.slice() };
  var live = { pos: 0, target: 0, state: "INIT", show: 0, travel: 1200 }, dirty = true, calm = window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;
  function seg(L, a, b, c, w, dash) { L.push({ a: a, b: b, c: c, w: w || 1, dash: dash || null }); }
  function box(L, x0, y0, z0, x1, y1, z1, c, w, dash) {
    var p = [[x0, y0, z0], [x1, y0, z0], [x1, y0, z1], [x0, y0, z1], [x0, y1, z0], [x1, y1, z0], [x1, y1, z1], [x0, y1, z1]];
    [[0, 1], [1, 2], [2, 3], [3, 0], [4, 5], [5, 6], [6, 7], [7, 4], [0, 4], [1, 5], [2, 6], [3, 7]].forEach(function (e) { seg(L, p[e[0]], p[e[1]], c, w, dash); });
  }
  function ring(L, cx, y, cz, r, c, w, n) { n = n || 20; for (var i = 0; i < n; i++) { var a = i / n * 6.2832, b = (i + 1) / n * 6.2832; seg(L, [cx + r * Math.cos(a), y, cz + r * Math.sin(a)], [cx + r * Math.cos(b), y, cz + r * Math.sin(b)], c, w); } }
  var yOf = function (depth) { return BODY.low + (live.travel - Math.max(0, Math.min(live.travel, depth))) / 1000; };   // 這個深度時，吊件底部離地幾公尺（深度 0 是最頂端，travel_max_mm 離地 0.8 m）
  var STATIC = [], SLAB = [];
  (function () {
    var R = ROOM, i, I = COL.ink;
    for (i = 0; i <= 8; i++) seg(STATIC, [0, 0, i], [R.wallX, 0, i], COL.rule, 0.6);               // 地板格線，每 1 m
    for (i = 0; i <= 8; i++) seg(STATIC, [i, 0, 0], [i, 0, R.wallZ], COL.rule, 0.6);
    seg(STATIC, [0, 0, 0], [0, R.ceil, 0], I, 1.5); seg(STATIC, [0, 0, 0], [0, 0, R.wallZ], I, 1.5);       // 左牆
    seg(STATIC, [0, R.ceil, 0], [0, R.ceil, R.wallZ], I, 1); seg(STATIC, [0, 0, R.wallZ], [0, R.ceil, R.wallZ], COL.mute, 0.8, [4, 5]);
    seg(STATIC, [0, 0, 0], [R.zoneW, 0, 0], I, 1.5); seg(STATIC, [0, R.ceil, 0], [R.wallX, R.ceil, 0], I, 1);   // 入口牆，中間有缺口
    seg(STATIC, [R.zoneW, 0, 0], [R.zoneW, R.ceil, 0], I, 1); seg(STATIC, [R.gapEnd, 0, 0], [R.gapEnd, R.ceil, 0], I, 1);
    seg(STATIC, [R.gapEnd, 0, 0], [R.wallX, 0, 0], I, 1.5); seg(STATIC, [R.wallX, 0, 0], [R.wallX, R.ceil, 0], COL.mute, 0.8, [4, 5]);
    seg(STATIC, [R.zoneW, 0, 0], [R.zoneW, 0, R.back], I, 1); seg(STATIC, [R.gapEnd, 0, 0], [R.gapEnd, 0, R.back], I, 1); seg(STATIC, [R.zoneW, 0, R.back], [R.gapEnd, 0, R.back], I, 1);   // 缺口後面的通道（深度沒量過）
    seg(STATIC, [R.doorA, 0, R.back], [R.doorA, R.doorH, R.back], I, 1.3); seg(STATIC, [R.doorB, 0, R.back], [R.doorB, R.doorH, R.back], I, 1.3); seg(STATIC, [R.doorA, R.doorH, R.back], [R.doorB, R.doorH, R.back], I, 1.3);
    seg(STATIC, [R.zoneW, 0, 0], [R.zoneW, 0, R.zoneD], COL.zone, 1.8);                                 // 我們的範圍：寬是圖上印的
    seg(STATIC, [0, 0, R.zoneD], [R.zoneW, 0, R.zoneD], COL.zone, 1.8, [8, 6]);                          // 深度是估計的
    SPK.forEach(function (k) { box(STATIC, k[1] - 0.0925, k[2] - 0.149, k[3] - 0.1155, k[1] + 0.0925, k[2] + 0.149, k[3] + 0.1155, COL.spk, 1.4); SLAB.push({ p: [k[1], k[2] + 0.36, k[3]], t: k[0], c: COL.spk, s: 12, b: 1 }); });
    seg(STATIC, [3.85, 0, 7.2], [3.85, 1.65, 7.2], COL.spk, 1); seg(STATIC, [3.85, 0.45, 7.2], [3.55, 0, 7.0], COL.spk, 0.8); seg(STATIC, [3.85, 0.45, 7.2], [4.15, 0, 7.0], COL.spk, 0.8); seg(STATIC, [3.85, 0.45, 7.2], [3.85, 0, 7.5], COL.spk, 0.8);   // SP3 在開放的那個角：落地架是三種做法之一
    box(STATIC, BODY.x - 0.22, R.ceil - 0.26, BODY.z - 0.16, BODY.x + 0.22, R.ceil, BODY.z + 0.16, COL.steel, 1.1, [4, 4]);   // 捲揚：位置、高度還沒確認
    seg(STATIC, [BODY.x - 1.6, R.ceil - 0.02, BODY.z], [BODY.x + 1.6, R.ceil - 0.02, BODY.z], COL.steel, 1, [4, 4]);          // 館方的鋼架（架在兩支桁架之間；長度、位置示意）
    var px = 5.4, pz = 5.4, M = COL.mute;                                                                // 一個 170 cm 的人，看比例用
    seg(STATIC, [px - 0.14, 0, pz], [px, 0.86, pz], M, 1); seg(STATIC, [px + 0.14, 0, pz], [px, 0.86, pz], M, 1); seg(STATIC, [px, 0.86, pz], [px, 1.46, pz], M, 1);
    seg(STATIC, [px, 1.38, pz], [px - 0.28, 0.95, pz], M, 1); seg(STATIC, [px, 1.38, pz], [px + 0.28, 0.95, pz], M, 1);
    for (i = 0; i < 12; i++) { var a = i / 12 * 6.2832, b = (i + 1) / 12 * 6.2832; seg(STATIC, [px + 0.12 * Math.cos(a), 1.58 + 0.12 * Math.sin(a), pz], [px + 0.12 * Math.cos(b), 1.58 + 0.12 * Math.sin(b), pz], M, 1); }
    SLAB.push({ p: [px, 1.86, pz], t: "170 cm", c: M, s: 11, v: 1 });
    SLAB.push({ p: [R.zoneW / 2, 0.02, R.zoneD], t: "我們的範圍：寬 4,031 mm", c: COL.zone, s: 12, dy: 15 });
    SLAB.push({ p: [R.zoneW + 0.12, 0.02, 1.9], t: "深度約 7.5 m（估計）", c: COL.zone, s: 12, a: "left" });
    SLAB.push({ p: [(R.doorA + R.doorB) / 2, R.doorH + 0.22, R.back], t: "門 2,311 × 2,020", c: I, s: 11 });
    SLAB.push({ p: [0, R.ceil + 0.22, 7.4], t: "天花 8.1 m", c: I, s: 11, v: 1 });
    SLAB.push({ p: [BODY.x, R.ceil + 0.3, BODY.z], t: "捲揚，裝在館方的鋼架上（位置、高度未確認）", c: COL.steel, s: 11, v: 1 });
  })();
  // 吊件：穀米 11/3 模型量到的幾個外框。ox、oy、oz 是「缸的中心、底板底面」在場景裡的位置
  function piece(L, ox, oy, oz, c, w, dash, detail) {
    box(L, ox + FR.x0, oy + FR.y0, oz + FR.z0, ox + FR.x1, oy + FR.y1, oz + FR.z1, c, w, dash);
    if (!detail) return;
    var lite = dash ? c : COL.steel;
    box(L, ox - 0.174, oy, oz - 0.15, ox + 0.176, oy + 0.005, oz + 0.15, c, 1);                          // 底板 35 × 30
    ring(L, ox, oy + 0.005, oz, 0.10, c, 1.2); ring(L, ox, oy + 0.255, oz, 0.10, c, 1.2);                 // 缸 Ø20 × 25
    for (var i = 0; i < 4; i++) { var a = i * 1.5708 + 0.7854; seg(L, [ox + 0.1 * Math.cos(a), oy + 0.005, oz + 0.1 * Math.sin(a)], [ox + 0.1 * Math.cos(a), oy + 0.255, oz + 0.1 * Math.sin(a)], c, 1.2); }
    box(L, ox - 0.323, oy + 0.37, oz - 0.15, ox + 0.338, oy + 0.64, oz + 0.27, lite, 0.9);               // 飾板（ABS 與膜）的外框
    box(L, ox - 0.202, oy + 0.019, oz + 0.089, ox - 0.172, oy + 0.10, oz + 0.189, lite, 0.9);            // 運算電腦
  }
  // 吊件的線框：吊件線框.json（外膜取自 11/15 概念算圖的幾何；框架、缸、飾板取自穀米 11/3 模型）。
  // 檔裡是 Z 朝上、原點在缸的中心與底板底面；這裡換成場景的軸（y 朝上）。開窗朝展間裡面：吊件實際朝哪邊還沒定，示意。
  var PIECE = __PIECE__, PSEG = [], GHOST = [], FOOT = [], HULLP = [], PB = { y0: FR.y0, y1: FR.y1, r: 0.36, cy: (FR.y0 + FR.y1) / 2 };
  var STYLE = { meridian: [COL.mem, 1.3], lobe: [COL.mem, 0.7], ring: [COL.mem, 1.1], window: [COL.memd, 2.0], band: [COL.memd, 0.8],
                bar: [COL.steel, 1.2], plate: [COL.ink, 1.0], jar: [COL.ink, 1.4], jar_side: [COL.ink, 1.2], panel: [COL.steel, 0.9], computer: [COL.steel, 0.9], copper: [COL.steel, 0.9] };
  var FINE = { lobe: 1, band: 1, bar: 1, panel: 1, computer: 1, copper: 1, plate: 1 };        // 吊件在畫面上很小的時候不畫這幾組，免得糊成一團
  (function () {
    if (!PIECE) return;
    var y0 = 1e9, y1 = -1e9, r = 0, bellyR = 0, conv = function (q) { return [q[0], q[2], -q[1]]; };
    ["shell", "frame"].forEach(function (part) {
      ((PIECE[part] || {}).groups || []).forEach(function (g) {
        var st = STYLE[g.name] || [COL.steel, 0.8], shell = part === "shell";
        (g.lines || []).forEach(function (ln) {
          var pts = ln.map(conv), n = pts.length, i, rr = 0;
          for (i = 0; i < n - 1 + (g.closed ? 1 : 0); i++) PSEG.push({ a: pts[i], b: pts[(i + 1) % n], c: st[0], w: st[1], g: g.name, shell: shell });
          if (g.name !== "band") pts.forEach(function (q) { y0 = Math.min(y0, q[1]); y1 = Math.max(y1, q[1]); r = Math.max(r, Math.sqrt(q[0] * q[0] + q[2] * q[2])); if (shell) HULLP.push(q); });
          if (shell && g.name === "ring") { pts.forEach(function (q) { rr = Math.max(rr, Math.sqrt(q[0] * q[0] + q[2] * q[2])); }); if (rr > bellyR) { bellyR = rr; FOOT = pts; } }
          if (shell && (g.name === "ring" || g.name === "meridian")) GHOST.push(g.closed ? pts.concat([pts[0]]) : pts);
        });
      });
    });
    if (y1 > y0) PB = { y0: y0, y1: y1, r: r, cy: (y0 + y1) / 2 };
  })();
  function stateCol() { return live.state === "MOVING" ? COL.moving : (live.state === "FAULT" || live.state === "LOCKOUT") ? COL.fault : COL.ink; }
  function midY() { return yOf(live.show) + PB.cy - PB.y0; }
  function scale(L, T) {                                    // 行程的刻度：跟著 status 的 travel_max_mm 重畫
    var sx = BODY.x + 0.78, sz = BODY.z, tr = live.travel, st = tr <= 600 ? 100 : tr <= 1500 ? 250 : 500, i;
    seg(L, [sx, yOf(tr), sz], [sx, yOf(0), sz], COL.mute, 1);
    for (i = 0; i <= tr; i += st) { seg(L, [sx, yOf(i), sz], [sx + 0.16, yOf(i), sz], COL.mute, 1); if (i && tr - i >= st * 0.4) T.push({ p: [sx + 0.24, yOf(i), sz], t: String(i), c: COL.mute, s: 11, a: "left", v: 1 }); }
    seg(L, [sx, yOf(tr), sz], [sx + 0.16, yOf(tr), sz], COL.mute, 1);
    T.push({ p: [sx + 0.24, yOf(0), sz], t: "深度 0 最頂端（離地 " + yOf(0).toFixed(1) + " m）", c: COL.mute, s: 11, a: "left", v: 1 });
    T.push({ p: [sx + 0.24, yOf(tr), sz], t: tr + " = travel_max_mm（離地 0.8 m）", c: COL.mute, s: 11, a: "left", v: 1 });
  }
  function dyn(L, T) {
    scale(L, T);
    var c = stateCol(), yb = yOf(live.show), oy = yb - PB.y0, top = oy + PB.y1, x = BODY.x, z = BODY.z, i, lx = x - PB.r - 0.2;
    var cy0 = PIECE ? oy + 0.72 : top;                                                                    // 兩條鋼索：11/15 概念算圖放在框架頂的高度、左右各 24 cm，往上收到捲揚（示意）
    [-1, 1].forEach(function (k) { seg(L, [x + k * (PIECE ? 0.24 : 0.12), cy0, z], [x + k * 0.07, ROOM.ceil - 0.26, z], COL.steel, 1.2); });
    seg(L, [x, yb, z], [x, 0, z], COL.steel, 0.8, [3, 5]);                                                // 垂到地面的輔助線
    if (FOOT.length) for (i = 0; i < FOOT.length; i++) { var q = FOOT[i], q2 = FOOT[(i + 1) % FOOT.length]; seg(L, [x + q[0], 0, z + q[2]], [x + q2[0], 0, z + q2[2]], COL.steel, 0.8, [3, 5]); }   // 地面上的投影
    else box(L, x + FR.x0, 0, z + FR.z0, x + FR.x1, 0, z + FR.z1, COL.steel, 0.8, [3, 5]);
    seg(L, [x + PB.r + 0.1, yb, z], [x + 0.94, yb, z], c, 2.2);                                           // 刻度上的指針
    T.push({ p: [lx, oy + PB.cy, z], t: live.show.toFixed(0) + " mm", c: c, s: 15, a: "right", b: 1 });
    T.push({ p: [lx, oy + PB.cy, z], t: "離地 " + yb.toFixed(2) + " m", c: COL.mute, s: 11, a: "right", dy: 16, v: 1 });
    var moving = live.state === "MOVING" && Math.abs(live.target - live.show) > 15, ty = yOf(live.target) - PB.y0;
    if (moving) T.push({ p: [lx, live.target > live.show ? ty + PB.y0 : ty + PB.y1, z], t: "目標 " + live.target.toFixed(0), c: COL.target, s: 12, a: "right", v: 1 });   // 字放在離吊件遠的那一邊
    if (!PIECE) { piece(L, x, oy, z, c, 1.7, null, true); if (moving) piece(L, x, ty, z, COL.target, 1.1, [5, 4], false); }   // 沒有線框檔：畫成方框
  }
  function basis(C) {
    var cp = Math.cos(C.pitch), sp = Math.sin(C.pitch), cy = Math.cos(C.yaw), sy = Math.sin(C.yaw);
    return { e: [C.t[0] + C.dist * cp * sy, C.t[1] + C.dist * sp, C.t[2] + C.dist * cp * cy], f: [-cp * sy, -sp, -cp * cy], r: [cy, 0, -sy], u: [-sp * sy, cp, -sp * cy] };
  }
  function toCam(B, p) { var x = p[0] - B.e[0], y = p[1] - B.e[1], z = p[2] - B.e[2]; return [x * B.r[0] + y * B.r[1] + z * B.r[2], x * B.u[0] + y * B.u[1] + z * B.u[2], x * B.f[0] + y * B.f[1] + z * B.f[2]]; }
  // 把一組線段與文字畫進畫布上的一塊（V：x、y、w、h；C：鏡頭）
  function render(V, C, L, T) {
    var B = basis(C), F = Math.min(V.h * 1.2, V.w * 1.3), NEAR = 0.15, flat = C.pitch > 1.15, i, s, a, b, k;
    g2.save(); g2.beginPath(); g2.rect(V.x, V.y, V.w, V.h); g2.clip(); g2.lineCap = "round";
    var sx = function (q) { return V.x + V.w / 2 + F * q[0] / q[2]; }, sy = function (q) { return V.y + V.h / 2 - F * q[1] / q[2]; };
    for (i = 0; i < L.length; i++) {
      s = L[i]; a = toCam(B, s.a); b = toCam(B, s.b);
      if (a[2] < NEAR && b[2] < NEAR) continue;
      if (a[2] < NEAR || b[2] < NEAR) { var n = a[2] < NEAR ? a : b, o = a[2] < NEAR ? b : a; k = (NEAR - n[2]) / (o[2] - n[2]); n[0] += (o[0] - n[0]) * k; n[1] += (o[1] - n[1]) * k; n[2] = NEAR; }
      g2.globalAlpha = Math.max(0.3, Math.min(1, 1.3 - (a[2] + b[2]) / 2 / (C.dist * 1.8)));
      g2.strokeStyle = s.c; g2.lineWidth = s.w * DPR; g2.setLineDash(s.dash ? s.dash.map(function (d) { return d * DPR; }) : []);
      g2.beginPath(); g2.moveTo(sx(a), sy(a)); g2.lineTo(sx(b), sy(b)); g2.stroke();
    }
    g2.setLineDash([]); g2.globalAlpha = 1; g2.textBaseline = "middle"; g2.lineJoin = "round";
    for (i = 0; i < T.length; i++) {
      s = T[i]; if (flat && s.v) continue;      // 從上方看時，講高度的字會疊在一起，不畫
      a = toCam(B, s.p); if (a[2] < NEAR) continue;
      g2.font = (s.b ? "600 " : "") + (s.s || 12) * DPR + "px 'PingFang TC', 'Noto Sans TC', sans-serif"; g2.textAlign = s.a || "center";
      var X = sx(a), Y = sy(a) + (s.dy || 0) * DPR, tw = g2.measureText(s.t).width, al = s.a || "center", m = 4 * DPR;
      if (X < V.x || X > V.x + V.w || Y < V.y || Y > V.y + V.h) continue;       // 標的東西不在畫面裡，字也不畫
      var x0 = al === "left" ? X : al === "right" ? X - tw : X - tw / 2;
      if (x0 < V.x + m) X += V.x + m - x0; else if (x0 + tw > V.x + V.w - m) X -= x0 + tw - (V.x + V.w - m);
      g2.strokeStyle = "rgba(236, 240, 243, .92)"; g2.lineWidth = 3.5 * DPR; g2.strokeText(s.t, X, Y); g2.fillStyle = s.c; g2.fillText(s.t, X, Y);
    }
    g2.restore();
  }
  function proj(V, C) {
    var B = basis(C), F = Math.min(V.h * 1.2, V.w * 1.3);
    var f = function (x, y, z) { var q = toCam(B, [x, y, z]); return q[2] < 0.15 ? null : [V.x + V.w / 2 + F * q[0] / q[2], V.y + V.h / 2 - F * q[1] / q[2], q[2]]; };
    f.F = F; return f;
  }
  function hull(pts) {                                    // 一堆點的外圍（凸包），給外膜鋪底色用
    pts.sort(function (a, b) { return a[0] - b[0] || a[1] - b[1]; });
    var cr = function (o, a, b) { return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0]); }, lo = [], up = [], i;
    for (i = 0; i < pts.length; i++) { while (lo.length > 1 && cr(lo[lo.length - 2], lo[lo.length - 1], pts[i]) <= 0) lo.pop(); lo.push(pts[i]); }
    for (i = pts.length - 1; i >= 0; i--) { while (up.length > 1 && cr(up[up.length - 2], up[up.length - 1], pts[i]) <= 0) up.pop(); up.push(pts[i]); }
    lo.pop(); up.pop(); return lo.concat(up);
  }
  // 吊件本體。off 是「缸的中心、底板底面」在場景裡的位置。離鏡頭遠的那一半畫淡，看得出前後
  function body(V, C, off, bad) {
    var P = proj(V, C), c0 = P(off[0], off[1] + PB.cy, off[2]), i, s, a, b, pts = [];
    if (!c0) return;
    var hpx = (PB.y1 - PB.y0) * P.F / c0[2] / DPR, small = hpx < 120, k = Math.max(0.6, Math.min(1.3, hpx / 170));
    g2.save(); g2.beginPath(); g2.rect(V.x, V.y, V.w, V.h); g2.clip(); g2.lineCap = "round"; g2.lineJoin = "round"; g2.setLineDash([]);
    for (i = 0; i < HULLP.length; i++) { a = P(off[0] + HULLP[i][0], off[1] + HULLP[i][1], off[2] + HULLP[i][2]); if (a) pts.push(a); }
    var h = hull(pts);
    if (h.length > 2) { g2.beginPath(); g2.moveTo(h[0][0], h[0][1]); for (i = 1; i < h.length; i++) g2.lineTo(h[i][0], h[i][1]); g2.closePath(); g2.fillStyle = bad ? "rgba(184, 50, 42, .12)" : "rgba(204, 104, 34, .14)"; g2.fill(); }
    for (i = 0; i < PSEG.length; i++) {
      s = PSEG[i]; if (small && FINE[s.g]) continue;
      a = P(off[0] + s.a[0], off[1] + s.a[1], off[2] + s.a[2]); b = P(off[0] + s.b[0], off[1] + s.b[1], off[2] + s.b[2]); if (!a || !b) continue;
      var back = (a[2] + b[2]) / 2 > c0[2] + 0.02;
      g2.globalAlpha = s.shell ? (back ? 0.26 : 1) : (back ? 0.4 : 0.9);
      g2.strokeStyle = bad && s.shell ? COL.fault : s.c; g2.lineWidth = s.w * k * DPR;
      g2.beginPath(); g2.moveTo(a[0], a[1]); g2.lineTo(b[0], b[1]); g2.stroke();
    }
    g2.restore();
  }
  function ghost(V, C, off) {                             // 目標位置：只畫外膜的幾圈與接縫，虛線
    var P = proj(V, C), i, j, a;
    g2.save(); g2.beginPath(); g2.rect(V.x, V.y, V.w, V.h); g2.clip(); g2.strokeStyle = COL.target; g2.lineWidth = DPR; g2.globalAlpha = 0.85; g2.setLineDash([5 * DPR, 4 * DPR]);
    for (i = 0; i < GHOST.length; i++) {
      g2.beginPath(); var on = false;
      for (j = 0; j < GHOST[i].length; j++) { a = P(off[0] + GHOST[i][j][0], off[1] + GHOST[i][j][1], off[2] + GHOST[i][j][2]); if (!a) { on = false; continue; } if (on) g2.lineTo(a[0], a[1]); else g2.moveTo(a[0], a[1]); on = true; }
      g2.stroke();
    }
    g2.restore();
  }
  function paint() {
    var W = cv.width, H = cv.height, L = STATIC.slice(), T = SLAB.slice(), V = { x: 0, y: 0, w: W, h: H };
    g2.clearRect(0, 0, W, H);
    dyn(L, T); render(V, cam, L, T);
    if (!PIECE) return;
    if (live.state === "MOVING" && Math.abs(live.target - live.show) > 15) ghost(V, cam, [BODY.x, yOf(live.target) - PB.y0, BODY.z]);
    body(V, cam, [BODY.x, yOf(live.show) - PB.y0, BODY.z], live.state === "FAULT" || live.state === "LOCKOUT");
  }
  function fit() { var r = cv.getBoundingClientRect(), w = Math.round(r.width * DPR), h = Math.round(r.height * DPR); if (w && h && (cv.width !== w || cv.height !== h)) { cv.width = w; cv.height = h; } dirty = true; }
  function tick() {
    var d = live.pos - live.show;
    if (d !== 0) { live.show = (calm || Math.abs(d) < 0.4) ? live.pos : live.show + d * 0.28; dirty = true; }
    if (follow) { var ty = midY(); if (Math.abs(cam.t[1] - ty) > 0.002) { cam.t = [BODY.x, ty, BODY.z]; dirty = true; } }
    if (dirty) { dirty = false; paint(); }
    requestAnimationFrame(tick);
  }
  (function () {
    var drag = null;
    cv.addEventListener("pointerdown", function (e) { drag = [e.clientX, e.clientY]; cv.setPointerCapture(e.pointerId); });
    cv.addEventListener("pointermove", function (e) { if (!drag) return; cam.yaw -= (e.clientX - drag[0]) * 0.008; cam.pitch = Math.max(-0.05, Math.min(1.52, cam.pitch + (e.clientY - drag[1]) * 0.006)); drag = [e.clientX, e.clientY]; dirty = true; });
    cv.addEventListener("pointerup", function () { drag = null; }); cv.addEventListener("pointercancel", function () { drag = null; });
    cv.addEventListener("wheel", function (e) { if (document.documentElement.scrollHeight > window.innerHeight + 4 && !e.ctrlKey && !e.metaKey) return; e.preventDefault(); cam.dist = Math.max(2.2, Math.min(40, cam.dist * Math.exp(e.deltaY * 0.0012))); dirty = true; }, { passive: false });
    function pick(name) { Array.prototype.forEach.call(document.querySelectorAll("button[data-view]"), function (b) { b.className = b.getAttribute("data-view") === name ? "on" : ""; }); }
    Array.prototype.forEach.call(document.querySelectorAll("button[data-view]"), function (b) {
      b.addEventListener("click", function () { var n = b.getAttribute("data-view"), v = VIEWS[n]; cam.yaw = v[0]; cam.pitch = v[1]; cam.dist = v[2]; follow = n === "near"; cam.t = follow ? [BODY.x, midY(), BODY.z] : HOME.slice(); dirty = true; pick(n); });
    });
    var q = /[?&]view=(\w+)/.exec(location.search);
    if (q && VIEWS[q[1]]) { var b0 = document.querySelector('button[data-view="' + q[1] + '"]'); if (b0) b0.click(); }
    window.addEventListener("resize", fit); fit(); requestAnimationFrame(tick);
  })();
  function draw(s) {
    $("offline").style.display = "none";
    $("state").textContent = s.state; $("state").className = "state " + s.state;
    $("hint").textContent = (HINT[s.state] || "") + (s.fault ? "（" + s.fault + "）" : "");
    $("pos").textContent = s.pos.toFixed(0);
    $("target").textContent = s.target.toFixed(0) + " mm";
    $("v").textContent = Math.abs(s.v).toFixed(1) + " mm/s" + (s.v > 0.05 ? " ↓" : s.v < -0.05 ? " ↑" : "");
    $("homed").textContent = (s.homed ? "true" : "false") + "、" + s.mode + "　行程 " + s.travel_max_mm + " mm";
    $("rpmacc").textContent = s.rpm ? s.rpm + "、" + s.acc : "未收到";
    var m = s.last_move;
    $("lastmove").textContent = m ? m.mm.toFixed(0) + " mm・" + m.sec.toFixed(1) + " s・均 " + m.avg.toFixed(1) + "・峰 " + m.peak.toFixed(1) + " mm/s" + (m.acc_s !== null ? "・加速 " + m.acc_s.toFixed(1) + " s" : "") : "無";
    live.pos = s.pos; live.target = s.target; live.state = s.state; live.travel = s.travel_max_mm; dirty = true;
    if (!live.got) { live.got = true; live.show = s.pos; }
    var pc = $("pConn"); pc.textContent = s.clients > 0 ? "Max 已連線" + (s.clients > 1 ? " × " + s.clients : "") : s.http ? "Max 經 HTTP" : "Max 未連線";
    pc.className = "pill" + (s.clients > 0 || s.http ? " on" : "");
    var judge = s.clients > 0 && s.conn_age !== null && s.conn_age >= 3;      // 剛連上的頭幾秒次數還不準，先不判定
    var pw = $("pPower");
    pw.textContent = !s.power ? "斷電" : !s.net ? "上電・網路未通" : "上電" + (s.time_scale !== 1 ? "・時間 × " + s.time_scale : "");
    pw.className = "pill" + (!s.power ? " bad" : s.net ? " on" : "");
    var c = s.counts || {};
    mark("c1", s.counts && s.counts.goto ? s.goto_refused === 0 : null, s.goto_refused + " 筆");
    mark("c2", judge ? s.status_rate >= 0.8 && s.status_rate <= 2.6 : null, s.status_rate.toFixed(1) + " /s");
    $("fcount").textContent = s.faults_1h ? "　這 1 小時故障 " + s.faults_1h + " 次。" : "";
    var fs = $("fsel"); if (!fs.options.length) (s.fault_list || []).forEach(function (f) { var o = document.createElement("option"); o.value = o.textContent = f; if (f === "motor stall") o.selected = true; fs.appendChild(o); });
    if (!tTouched && document.activeElement !== $("tmax")) $("tmax").value = s.travel_max_mm;
    mark("c3", s.goto_min_gap === null ? null : s.goto_bad_gap === 0, s.goto_min_gap === null ? "待 2 筆" : "最短 " + s.goto_min_gap.toFixed(1) + " s" + (s.goto_bad_gap ? "・過短 " + s.goto_bad_gap : ""));
    mark("c4", s.goto_min_delta === null ? null : s.goto_bad_delta === 0, s.goto_min_delta === null ? "待 2 筆" : "最小 " + s.goto_min_delta.toFixed(0) + " mm" + (s.goto_bad_delta ? "・過小 " + s.goto_bad_delta : ""));
    $("counts").innerHTML = ["goto", "stop", "reset", "home", "ping", "status", "安裝指令", "未知", "格式錯誤"].filter(function (k) { return c[k] || k === "goto" || k === "stop"; })
      .map(function (k) { return '<span style="white-space:nowrap">' + k + "<b>" + (c[k] || 0) + "</b></span>"; }).join(" ");
    $("port").textContent = s.port;
    if (s.port !== 5050 && $("hint0")) $("hint0").textContent = "尚無資料。「連本機模擬機台」只連 5050：在 Max 送 ; lift_in host 127.0.0.1 " + s.port;
    var g = s.since_goto;
    $("between").textContent = g ? "距上一筆 goto " + g.sec + " s　status " + g.status : "尚無 goto";
    var L = s.latest || {}, ks = $("kinds");
    KINDS.forEach(function (k) {
      var e = L[k[0]], li = rows[k[0]];
      if (!e && k[2]) { li.style.display = "none"; li.setAttribute("data-n", "-1"); return; }
      li.style.display = "";
      if (!e) { if (li.getAttribute("data-n") !== "0") { li.setAttribute("data-n", "0"); li.className = "none"; li.innerHTML = '<span class="name">' + k[0] + "<small>" + k[1] + '</small></span><span class="line">未收到</span>'; } return; }
      if (li.getAttribute("data-n") === String(e.n)) return;
      li.setAttribute("data-n", e.n);
      li.innerHTML = '<span class="name">' + k[0] + "<small>" + k[1] + "　#" + e.n + "</small></span>" +
        '<span class="line" title="' + esc(e.in_zh) + '"><b>RX</b>' + esc(e["in"]) + "</span>" +
        '<span class="line back" style="grid-column:2" title="' + esc(e.out_zh) + '"><b>TX</b>' + esc(e.out) + "</span>";
      li.className = "hit"; setTimeout(function () { li.className = ""; }, 120);
    });
    if (!kTouched && document.activeElement !== $("k")) $("k").value = s.mmps_per_rpm;
    if (s.seq < seen) { seen = 0; first = true; }               // 紀錄被清掉或程式重開
    if (s.log.length) {
      var ul = $("log"); if (first) { ul.innerHTML = ""; first = false; }
      s.log.forEach(function (e) {
        if (e.n <= seen) return; seen = e.n;
        var li = document.createElement("li"); li.className = "k-" + e.kind;
        li.innerHTML = "<time>" + esc(e.t) + '</time><span class="what">' + esc(e.text) + "</span>" + (e.warn ? '<span class="warn">' + esc(e.warn) + "</span>" : "") + (e.raw ? '<span class="raw">' + esc(e.raw) + "</span>" : "");
        ul.insertBefore(li, ul.firstChild);
      });
      while (ul.children.length > 200) ul.removeChild(ul.lastChild);
    }
  }
  function poll() {
    fetch("/state?since=" + seen, { cache: "no-store" }).then(function (r) { return r.json(); }).then(draw)
      .catch(function () { $("offline").style.display = "block"; }).then(function () { setTimeout(poll, 200); });
  }
  function sim(body) { fetch("/sim", { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) }); }
  Array.prototype.forEach.call(document.querySelectorAll("button[data-do]"), function (b) {
    b.addEventListener("click", function () { var d = b.getAttribute("data-do"); if (d === "clear") { seen = 0; first = true; $("log").innerHTML = '<li class="empty">已清除</li>'; } sim(d === "fault" ? { do: d, fault: $("fsel").value } : { do: d }); });
  });
  $("k").addEventListener("input", function () { kTouched = true; });
  $("tmax").addEventListener("input", function () { tTouched = true; });
  $("tset").addEventListener("click", function () { var v = parseInt($("tmax").value, 10); if (v >= 50 && v <= 3923) sim({ travel_max_mm: v }); tTouched = false; });
  $("kset").addEventListener("click", function () { var v = parseFloat($("k").value); if (v >= 0.001 && v <= 5) sim({ mmps_per_rpm: v }); kTouched = false; });   // 超出 0.001 到 5 的不送，欄位回到現在的值
  poll();
})();
</script>
</body>
</html>
"""


def piece_json():
    """吊件的線框（外膜、框架、缸）：同一個資料夾的 吊件線框.json。沒有這個檔，網頁就把吊件畫成一個方框。"""
    try:
        with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "吊件線框.json"), encoding="utf-8") as fh:
            return json.dumps(json.load(fh), ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/")
    except (OSError, ValueError):
        return "null"


PAGE = PAGE.replace("__PIECE__", piece_json())

def port_busy(port):
    """127.0.0.1 的這個埠是不是已經有程式在聽（例如 假機台.py）。用 --host 0.0.0.0 開時系統不一定會擋，所以先試一次。"""
    import socket
    try:
        with socket.create_connection(("127.0.0.1", port), 0.3):
            return True
    except OSError:
        return False


async def main():
    global TCP
    for port in (args.port, args.web):
        if port_busy(port):
            raise OSError(f"127.0.0.1:{port} 已經有程式在聽")
    TCP = await asyncio.start_server(tcp_client, args.host, args.port)   # 先占住埠，確定開得起來；開機中（網路未通）時 sim_loop 會關掉
    web = await asyncio.start_server(http_client, args.host, args.web)
    shown = "127.0.0.1" if args.host in ("0.0.0.0", "") else args.host
    how = "吊件控制按「連本機模擬機台」" if args.port == 5050 else f"這個埠要在 Max 送 ; lift_in host 127.0.0.1 {args.port}"
    print(f"模擬機台 v2（proto {PROTO}、fw {FW}）：TCP {args.host}:{args.port}（{how}），k = {args.mmps_per_rpm:g} mm/s 每 rpm，"
          f"行程 {dev.travel_max} mm，時間 × {args.time_scale:g}。")
    print(f"網頁：http://{shown}:{args.web}/　用瀏覽器打開。HTTP 指令：POST http://{shown}:{args.web}/api　Ctrl+C 結束。", flush=True)
    loop = asyncio.ensure_future(sim_loop())
    async with web:
        try:
            await web.serve_forever()
        finally:                                       # 先把連線關掉再離開：Python 3.12 起，伺服器關閉時會等所有連線結束
            loop.cancel()
            if TCP is not None:
                TCP.close()
            for w in list(WRITERS) + list(HTTPW):
                try: w.close()
                except Exception: pass

try:
    asyncio.run(main())
except KeyboardInterrupt:
    pass
except OSError as e:
    print(f"開不起來：{e}\n多半是埠被佔用。假機台.py 和這支只能跑一個（都用 {args.port}）；先把另一個關掉，或加 --port、--web 換埠（換了 --port，要在 Max 送 ; lift_in host 127.0.0.1 埠號）。")
    raise SystemExit(1)
