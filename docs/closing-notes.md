# Lift control at closing · 閉展時的吊件控制

[Gwangju exhibition](../README.md) · [Sound and camera](https://github.com/chipohao/culture-loop)

The exhibition closed on 30 December 2026. This note records what each version can demonstrate. The software in this repository runs on the host computer. The motor board runs separate firmware by 穀米機工.

展覽於 2026 年 12 月 30 日結束。本庫提供電腦端的吊件控制程式和模擬器。馬達控制板另行執行穀米機工開發的韌體。

## Versions · 版本對照

| Component | Version | Scope |
| --- | --- | --- |
| [Browser viewer](../吊件模擬/模擬機台網頁.py) | 0.3.1 model | Visualizes absolute depth targets · 絕對深度示意 |
| [Node.js test](../測試/測試吊件相對移動.js) | 0.3.2 model | Exercises relative motion and reconnect logic · 相對位移與重連模擬 |
| [Published Max script](../cl_lift.js) | v1.27 | Tracks the depth estimate and sends relative moves · 估算吊件深度，送出相對位移 |
| Motor board at closing | 0.3.4, protocol 2 | Installed on 18 December. Homing was disabled · 12 月 18 日更新，回零停用 |

The closing report describes v1.27 and proposes a position recovery change under the name v1.28. The file archived from the exhibition computer on 31 December already carried that label. Its changes only affect polling and reconnection timing. It does not implement the proposed position correction. The archive cannot establish which revision was loaded during the incident.

閉展報告以 v1.27 說明位置估算，將建議的位置修正稱為 v1.28。12 月 31 日從展場電腦保存的程式已標為 v1.28，與公開版相比只調整了查詢與重連間隔，仍缺報告建議的位置修正。僅憑事後備份，無法確認事故當時載入的版本。

## What a restart can hide · 重啟後的位置差異

On 30 December the controller restarted during a move. The motor driver had a separate supply and could finish the segment while the host was receiving no position reports. The host estimated travel up to the restart. When the controller returned with a new zero, Max could accept a plausible depth without detecting the difference. The team did not measure the final physical position. The cause of the network interruptions remains unresolved.

12 月 30 日，控制板在吊件移動途中重啟。驅動器獨立供電，可能在電腦收不到位置回報時繼續走完這段行程。Max 只估算到重啟那一刻。控制板重設座標後，即使通訊恢復、回報就緒，Max 仍可能接受有偏差的估計值。閉展時未量測實際位置，網路中斷的原因也尚未確認。

## Offline checks · 離線核對

From the lift repository root, run the following command with Node.js. The test uses a temporary directory, a mock Max API and a local TCP server on loopback. It does not require Max or an attached lift.

在吊件程式庫根目錄執行下列指令。程式在暫存目錄使用模擬的 Max 介面，透過本機回環位址連到模擬控制板，無須開啟 Max 或連接實機。

```sh
node 測試/測試吊件相對移動.js
```

The twelve scenarios include reconnecting after a dropped connection, a controller restart, a direction change and a stop during a move. Success ends with `全部通過`. The mock does not independently measure a drive continuing to move during a firmware restart.

十二組情境包含斷線重連、重啟、方向改變與途中停止。成功時末行顯示「全部通過」。模擬控制板沒有獨立運轉的驅動器，無法用這項測試確認重啟後的實際位置。

## Before reuse · 重展前

The upper limit switch failed during the exhibition. Treat the saved offset as a historical record. Arrange a qualified inspection of the suspension, travel protection and position reference before reuse. A further acceptance test should cover the case where the controller resets but the drive stays powered. The proposed acceptance criterion is that automatic movement remains suspended until the physical position is verified. This safeguard has not been validated in v1.27.

展期間上限位開關故障。舊位置檔僅供追查，重展前須由專業人員檢查吊掛、行程保護及定位基準。建議驗收時另涵蓋「控制板重啟、驅動器持續供電」的情境，確認實際位置尚未核實時，系統會暫停自動續行。v1.27 尚未通過這項驗證。

The vendor's firmware, electronics drawings, diagnostic logs and venue settings are outside this public repository. 本庫不含廠商韌體、電路圖、原始紀錄或場館設定。
