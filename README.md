# Culture Loop · Lift control

**Lythologies · Gwangju Media Art Platform (G.MAP), South Korea · December 2026**

[Closing notes · 閉展版本與重展注意事項](docs/closing-notes.md) · [Sound and Jetson · 聲音與影像分析](https://github.com/chipohao/culture-loop) · [Offline simulator](#explore-the-lift-offline) · [MIT license](LICENSE)

<p>
  <img src="docs/images/gallery.webp" width="62.4%" alt="Culture Loop suspended above a pool of light in the gallery at G.MAP">
  <img src="docs/images/structure.webp" width="35.1%" alt="Low-angle view of the suspension point, curved translucent layers and internal supports">
</p>

In *Culture Loop*, a suspended sculpture rises and falls as synthesized Korean speech breaks into fragments and comes back together. The sound program expresses the degree of fragmentation as a value between 0 and 1. The [Max patch](./吊件控制.maxpat) uses that value to set the lift’s target depth. A higher value generally draws the sculpture upward.

《培養迴路》展場全景與吊掛結構近照。Max 程式接收聲音主控傳來的語音破碎度，換算成吊件的目標深度。語句越破碎，吊件的目標位置通常越高。

[Artwork, sound and video](https://sonicsensorylab.art/works/culture-loop/) · [中文作品介紹](https://sonicsensorylab.art/zh/works/culture-loop/) · [Download ZIP](https://github.com/chipohao/culture-loop-lift-control/archive/refs/heads/main.zip)

## Explore the lift offline

Download and extract the ZIP above, or clone the repository. Keep the patch, scripts and subfolders together.

```sh
git clone https://github.com/chipohao/culture-loop-lift-control.git
cd culture-loop-lift-control
```

**[3D viewer](./吊件模擬/模擬機台網頁.py) · 網頁模擬器**

Run this command in the project folder, then open `http://127.0.0.1:8750/`. The viewer models firmware 0.3.1 and displays absolute targets. Python 3 is the only requirement.

```sh
python3 吊件模擬/模擬機台網頁.py
```

**[Exhibition tests](./測試/測試吊件相對移動.js) · 展場版測試**

The Node.js test uses a separate mock controller to check relative movement, connection loss and position recovery with firmware 0.3.2. It runs without Max or the browser. The final line reads `全部通過` when all tests pass.

```sh
node 測試/測試吊件相對移動.js
```

解壓縮後保留資料夾結構，在專案根目錄執行指令。Python 網頁模擬器依韌體 0.3.1 顯示絕對深度。Node.js 測試以 0.3.2 的行為模擬分段移動與斷線重連，閉展時實機使用 0.3.4。測試成功時，最後一行會顯示「全部通過」。

### Reading the simulator

![Browser simulator showing a wireframe of the suspended sculpture, current depth, target depth and the controller message log](docs/images/lift-simulator.png)

The solid outline shows the simulated position. The dashed outline marks the target at **840 mm**. In the center, the depth increases as the sculpture descends. On the right, **RX** lists incoming commands and **TX** shows the simulator’s replies. This screenshot uses a local test client.

模擬畫面左側的實線是吊件目前位置，虛線是目標位置。中央顯示深度，往下移時數值增加。右側列出模擬器收到的指令與回覆。圖中數值來自本機測試。

### Using the viewer with Max

1. Select **吊件** for the close-up shown above or **全景** for the entire room. Drag to rotate and scroll to zoom. The viewer waits for a client to send a target.
2. **Keep the test computer off the live lift network.** The patch tries its saved or default controller address as soon as it opens.
3. Open `吊件控制.maxpat` in Max 8 or 9 with Node for Max. In the green **B** section, choose **連本機模擬機台** to connect to the local simulator on TCP port `5050`. **看模擬網頁** opens the viewer.

在模擬網頁選「吊件」看近景，選「全景」看展間。若要用 Max 測試，請先讓測試電腦離開實機網路，因為開檔時程式會自動嘗試連線。開啟 `吊件控制.maxpat` 後，在綠色 B 區選「連本機模擬機台」，再按「看模擬網頁」。

## Exhibition controller · v1.27

**Max v1.27 · Protocol 2 · Firmware 0.3.2 on 16 December, upgraded to 0.3.4 on 18 December 2026**

At G.MAP the controller ran in `install` mode without homing. In this configuration the board did not enforce travel limits. [The Max control script](./cl_lift.js) tracked depth and restricted exhibition targets to **600–1,700 mm**. The exhibition patch used relative moves in place of `goto` and disabled `home` and `reset`. A fresh checkout has different depth limits.

光州展場的控制板使用 `install` 模式，未執行回零，控制板本身不限制行程。展場由 Max 記錄深度，目標範圍設為 600 至 1,700 mm。程式只送相對位移，並停用回零與重設指令。程式庫的預設深度範圍與展場設定不同。

### How Max tracks depth

Depth increases downward. The board can restart at zero while the sculpture is still suspended partway down. Max keeps an offset so it can express both positions in the same coordinates.

```text
estimated depth = controller position (pos_mm) + stored offset
```

In the [offline test](./測試/測試吊件相對移動.js), the sculpture starts at a depth of **1,700 mm** and the board reads **0 mm**. To rise to **1,000 mm**, the controller moves **−500 mm** and then **−200 mm**. The board now reads **−700 mm**. Adding the 1,700 mm offset gives the new depth of 1,000 mm.

深度由上往下算。離線測試中，吊件起始深度為 1,700 mm，控制板從 0 開始記錄。分兩段上升 500 mm 和 200 mm 後，控制板回報 −700 mm。加上 1,700 mm 的偏移量，得到目前深度 1,000 mm。

Max saves position and motion state in `紀錄/吊件位置.json`. After reconnecting, it compares controller uptime with the saved record. If the board restarted during a move, the recovered depth is an estimate. When the software cannot verify the position, it withholds further movement.

Max 將位置與移動狀態存檔，重連後依控制板的開機時間判斷是否重啟。若重啟發生在移動途中，程式只能推估深度。無法確認位置時，程式暫停送出移動指令。

### Communication with the controller · 和控制板的通訊（v1.27）

| Event | What Max does |
| --- | --- |
| Connection | Opens a single TCP connection on port `5000`. Requests `diag` to read `uptime_s`. |
| Normal operation | Sends `status` once per second. Replies also serve as a heartbeat. |
| Loss of contact | Closes the connection after 5 seconds without a reply. Retries 2 seconds after disconnection. |
| Relative move | Waits for `READY` before each `jog_mm` segment. Each segment is at most 500 mm. Exhibition speed is capped at 220 rpm. |
| Target changes during motion | Sends `stop` and waits for the board to stop before requesting the next segment. |
| Motion in the opposite direction | If the discrepancy exceeds 30 mm, Max sends `stop` and invalidates its position estimate. |

展場只保留一條 TCP 連線，每秒查詢一次狀態。連續 5 秒沒有回覆就斷線，2 秒後重連。每段移動前須等控制板就緒。若途中更換目標，程式先讓吊件停下。若反向移動超過 30 mm，程式會送出停止指令，並取消位置確認。

### Field notes · Gwangju, December 2026

- **13 Dec, 16:52 KST** — The controller stopped responding after about 2.8 days on one connection and a 22-second interruption at 12:50. At the time, Max polled every 0.5 seconds. It responded again after a power cycle.
- **16 Dec, 10:12 KST** — The controller stopped responding 51 minutes after startup. HTTP checks had run alongside the TCP client, which reconnected three times in four minutes. The team then discontinued HTTP polling and kept a single TCP connection. The cause of the outages remains undetermined.

12 月 13 日與 16 日，控制板兩度失聯。第二次失聯後，團隊停用額外的 HTTP 查詢，改由 Max 透過同一條 TCP 連線讀取狀態。紀錄未能確定失聯原因。

- **30 Dec** — A controller restart during motion exposed a gap between the host estimate and possible physical travel. The final depth was not measured. [Closing notes and test coverage](docs/closing-notes.md).

12 月 30 日移動途中控制板重啟，電腦推估的位置可能與實際深度不同，閉展時未實測。詳見[閉展紀錄與測試範圍](docs/closing-notes.md)。

## Files and earlier versions

- [吊件控制.maxpat](./吊件控制.maxpat) — Max interface for the lift. 吊件控制面板。
- [cl_lift.js](./cl_lift.js) — Motion, position tracking and connection handling. 移動、位置換算與連線管理。
- [先讀我.md](./先讀我.md) — Chinese setup guide for the **6 December v2 package**, sound controller v1.15 and firmware 0.3.1. Its automatic homing and absolute `goto` instructions apply to the earlier setup. The 29 November v1.12 package had compatibility issues with firmware 0.3.1.

舊版中文手冊記錄 12 月 6 日的測試方式。該版會先回零，再依絕對深度移動。12 月 16 日的展場版則以相對位移控制吊件。

## License · 授權

The [MIT license](LICENSE) covers the original control software, simulator and technical documentation. Photographs, artwork and third-party components remain with their respective rights holders. The public [sound patch](https://github.com/chipohao/culture-loop/tree/main/sound) is isolated from motor commands. Use the simulator for offline study.

本庫自製的吊件控制程式、模擬器與技術文件採 MIT 授權。作品、照片及第三方元件的權利由原權利人保留。公開版聲音程式已停用實體吊件連動，可另開模擬器查看升降過程。

---

*Culture Loop* (2026) by **Lythologies** — Rae Hsu 徐叡平 and Po-Hao Chi 紀柏豪<br>
Mechanical design and fabrication · 機構設計與製作　穀米機工
