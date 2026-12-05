# Culture Loop 吊件控制

用 Max 控制穀米的吊件升降機台。只要打開一個檔：`吊件控制.maxpat`。

## 下載

按這頁右上方綠色的 **Code** → **Download ZIP**，解壓縮後打開資料夾裡的 `吊件控制.maxpat`。
（解壓縮出來的資料夾名稱會是 `culture-loop-lift-control-main`，和 Google Drive 那份的名稱不同，內容一樣。）

會用 git 的話也可以：

```
git clone https://github.com/chipohao/culture-loop-lift-control.git
```

## 怎麼用

**先讀 [`先讀我.md`](先讀我.md)**：怎麼連模擬機台或真的機台、接真機之前的安全事項、自動模式怎麼動。

版本：v2（2026-12-06，主控 v1.15），對接穀米韌體 0.3.1（協議 proto 2）。v1.12（2026-11-29）連 0.3.1 會出問題，請改用這一版。

v2 主要的變化：深度 0 是最頂端；機台上電自動回零，回零完成前不送目標；行程上限讀機台回報的 `travel_max_mm`；同一台機台同時只能有一個程式連，手動測試請用 curl 打 `http://<控制板IP>/api`，不要用 nc。細節見 `先讀我.md`。

這一版只做了離線測試（用模擬機台），還沒接過真機。
