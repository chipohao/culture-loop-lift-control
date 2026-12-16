{
 "patcher": {
  "fileversion": 1,
  "appversion": {
   "major": 9,
   "minor": 2,
   "revision": 1,
   "architecture": "x64",
   "modernui": 1
  },
  "classnamespace": "box",
  "rect": [
   1320,
   40,
   590,
   432
  ],
  "openinpresentation": 1,
  "default_fontsize": 12.0,
  "default_fontname": "Arial",
  "gridsize": [
   15.0,
   15.0
  ],
  "boxes": [
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1270,
      2035,
      60,
      40
     ],
     "background": 1,
     "ignoreclick": 1,
     "bgcolor": [
      0.97,
      0.97,
      0.95,
      1.0
     ],
     "border": 0,
     "rounded": 6,
     "presentation": 1,
     "presentation_rect": [
      0,
      0,
      590,
      432
     ],
     "id": "obj-383"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      760,
      2035,
      60,
      40
     ],
     "background": 1,
     "ignoreclick": 1,
     "bgcolor": [
      0.92,
      0.93,
      0.94,
      1.0
     ],
     "border": 0,
     "rounded": 6,
     "presentation": 1,
     "presentation_rect": [
      606,
      52,
      588,
      256
     ],
     "id": "obj-399"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      830,
      2035,
      60,
      40
     ],
     "background": 1,
     "ignoreclick": 1,
     "bgcolor": [
      0.99,
      0.89,
      0.76,
      1.0
     ],
     "border": 0,
     "rounded": 6,
     "presentation": 1,
     "presentation_rect": [
      612,
      78,
      576,
      116
     ],
     "id": "obj-400"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      900,
      2035,
      60,
      40
     ],
     "background": 1,
     "ignoreclick": 1,
     "bgcolor": [
      0.84,
      0.94,
      0.85,
      1.0
     ],
     "border": 0,
     "rounded": 6,
     "presentation": 1,
     "presentation_rect": [
      612,
      198,
      576,
      76
     ],
     "id": "obj-401"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      970,
      2035,
      60,
      40
     ],
     "background": 1,
     "ignoreclick": 1,
     "bgcolor": [
      0.95,
      0.95,
      0.95,
      1.0
     ],
     "border": 0,
     "rounded": 6,
     "presentation": 1,
     "presentation_rect": [
      606,
      314,
      588,
      236
     ],
     "id": "obj-402"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1040,
      2035,
      60,
      40
     ],
     "background": 1,
     "ignoreclick": 1,
     "bgcolor": [
      0.92,
      0.93,
      0.94,
      1.0
     ],
     "border": 0,
     "rounded": 6,
     "presentation": 1,
     "presentation_rect": [
      606,
      556,
      588,
      96
     ],
     "id": "obj-403"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1110,
      2035,
      60,
      40
     ],
     "background": 1,
     "ignoreclick": 1,
     "bgcolor": [
      0.95,
      0.95,
      0.95,
      1.0
     ],
     "border": 0,
     "rounded": 6,
     "presentation": 1,
     "presentation_rect": [
      606,
      710,
      588,
      84
     ],
     "id": "obj-404"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1180,
      2035,
      60,
      40
     ],
     "background": 1,
     "ignoreclick": 1,
     "bgcolor": [
      0.86,
      0.91,
      0.98,
      1.0
     ],
     "border": 0,
     "rounded": 6,
     "presentation": 1,
     "presentation_rect": [
      1200,
      52,
      594,
      742
     ],
     "id": "obj-405"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "吊件控制（編輯畫面）。操作請用面板：⌘⌥E 切換。由上往下：① 面板參數 → ② 按鈕 → ③ node.script（cl_lift.js）與分送 → ④ 顯示 → ⑤ 只在面板出現的文字。\n長距離都用 send／receive：面板的數字和按鈕送到 s lift_in，node 的回報經 route 送到 lift_d_*。cl_lift.js 要和這個 patch 放在同一個資料夾。",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      6,
      1400,
      40.0
     ],
     "fontsize": 12,
     "id": "obj-1"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "① 面板參數：預設值（loadmess set，只顯示）→ 數字 → 加上名稱 → s lift_in。node 啟動後會送 ready，r lift_resend 讓每個數字送一次（多開的視窗不會把預設值送進正在跑的那一份）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      48,
      1400,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-2"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "目標 mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      70,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      56,
      190,
      60,
      20
     ],
     "id": "obj-3",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 500",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      94,
      109,
      22
     ],
     "id": "obj-4"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      130,
      94,
      90,
      22
     ],
     "id": "obj-5"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_travel",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      130,
      124,
      102,
      22
     ],
     "id": "obj-6"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 0",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      130,
      154,
      40,
      22
     ],
     "id": "obj-7"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend maximum",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      130,
      184,
      102,
      22
     ],
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      214,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      118,
      188,
      66,
      24
     ],
     "minimum": 5,
     "id": "obj-9",
     "fontsize": 14.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend target",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      244,
      96,
      22
     ],
     "id": "obj-10"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      274,
      65,
      22
     ],
     "id": "obj-11"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "rpm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      240,
      70,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      194,
      190,
      32,
      20
     ],
     "id": "obj-12",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 220",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      240,
      94,
      109,
      22
     ],
     "id": "obj-13"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      350,
      94,
      90,
      22
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      240,
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      226,
      188,
      56,
      24
     ],
     "minimum": 1,
     "maximum": 600,
     "id": "obj-15",
     "fontsize": 14.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend rpm",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      240,
      154,
      77,
      22
     ],
     "id": "obj-16"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      240,
      184,
      65,
      22
     ],
     "id": "obj-17"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "acc",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      460,
      70,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      292,
      190,
      32,
      20
     ],
     "id": "obj-18",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 135",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      460,
      94,
      109,
      22
     ],
     "id": "obj-19"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      570,
      94,
      90,
      22
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      460,
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      324,
      188,
      56,
      24
     ],
     "minimum": 0,
     "maximum": 255,
     "id": "obj-21",
     "fontsize": 14.0
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend acc",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      460,
      154,
      77,
      22
     ],
     "id": "obj-22"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      460,
      184,
      65,
      22
     ],
     "id": "obj-23"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "展覽模式（跟著聲音，快慢交替）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1560,
      70,
      216,
      22.0
     ],
     "fontsize": 16.0,
     "presentation": 1,
     "presentation_rect": [
      108,
      226,
      400,
      24
     ],
     "id": "obj-24",
     "fontface": 1,
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1560,
      94,
      96,
      22
     ],
     "id": "obj-25"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_auto",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1670,
      124,
      90,
      22
     ],
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1670,
      154,
      77,
      22
     ],
     "id": "obj-27"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1560,
      184,
      24,
      24
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      56,
      226,
      44,
      44
     ],
     "id": "obj-28",
     "checkedcolor": [
      0.1,
      0.45,
      0.85,
      1.0
     ],
     "bgcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "uncheckedcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend auto",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1560,
      214,
      84,
      22
     ],
     "id": "obj-29"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1560,
      244,
      65,
      22
     ],
     "id": "obj-30"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "間隔 秒",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      680,
      70,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      296,
      90,
      20
     ],
     "id": "obj-31",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 180",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      680,
      94,
      109,
      22
     ],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      790,
      94,
      90,
      22
     ],
     "id": "obj-33"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      680,
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1300,
      294,
      60,
      22
     ],
     "minimum": 5,
     "id": "obj-34"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend interval",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      680,
      154,
      109,
      22
     ],
     "id": "obj-35"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      680,
      184,
      65,
      22
     ],
     "id": "obj-36"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "每段停 秒",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      900,
      70,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1380,
      296,
      80,
      20
     ],
     "id": "obj-37",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 10",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      900,
      94,
      102,
      22
     ],
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1010,
      94,
      90,
      22
     ],
     "id": "obj-39"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      900,
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1460,
      294,
      60,
      22
     ],
     "minimum": 0,
     "id": "obj-40"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend pausemin",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      900,
      154,
      109,
      22
     ],
     "id": "obj-41"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      900,
      184,
      65,
      22
     ],
     "id": "obj-42"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1120,
      70,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1525,
      296,
      20,
      20
     ],
     "id": "obj-43",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 30",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1120,
      94,
      102,
      22
     ],
     "id": "obj-44"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1230,
      94,
      90,
      22
     ],
     "id": "obj-45"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1120,
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1545,
      294,
      60,
      22
     ],
     "minimum": 0,
     "id": "obj-46"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend pausemax",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1120,
      154,
      109,
      22
     ],
     "id": "obj-47"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1120,
      184,
      65,
      22
     ],
     "id": "obj-48"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "這次用的資料：左＝0，右＝1",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      70,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      210,
      576,
      20
     ],
     "id": "obj-49",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 0.5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1340,
      94,
      109,
      22
     ],
     "id": "obj-50"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1450,
      94,
      90,
      22
     ],
     "id": "obj-51"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_data",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1450,
      124,
      90,
      22
     ],
     "id": "obj-52"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1450,
      154,
      77,
      22
     ],
     "id": "obj-53"
    }
   },
   {
    "box": {
     "maxclass": "slider",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1340,
      184,
      180,
      22
     ],
     "floatoutput": 1,
     "size": 1.0,
     "orientation": 1,
     "presentation": 1,
     "presentation_rect": [
      1210,
      232,
      380,
      22
     ],
     "id": "obj-54"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend data",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1340,
      214,
      84,
      22
     ],
     "id": "obj-55"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1340,
      244,
      65,
      22
     ],
     "id": "obj-56"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "測試用：假數據自己變化（平常關）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1780,
      70,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1238,
      264,
      300,
      20
     ],
     "id": "obj-57",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1780,
      94,
      96,
      22
     ],
     "id": "obj-58"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1780,
      124,
      24,
      24
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1210,
      262,
      22,
      22
     ],
     "id": "obj-59",
     "bgcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "uncheckedcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "checkedcolor": [
      0.1,
      0.45,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fake",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1780,
      154,
      84,
      22
     ],
     "id": "obj-60"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1780,
      184,
      65,
      22
     ],
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_data",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2000,
      70,
      90,
      22
     ],
     "id": "obj-62"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2000,
      100,
      77,
      22
     ],
     "id": "obj-63"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      2000,
      130,
      60,
      22
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      1600,
      232,
      60,
      22
     ],
     "id": "obj-64"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "安全範圍 mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2500,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      324,
      90,
      20
     ],
     "id": "obj-65",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 100",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2500,
      324,
      109,
      22
     ],
     "id": "obj-66"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2610,
      324,
      90,
      22
     ],
     "id": "obj-67"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_safelo",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2610,
      354,
      102,
      22
     ],
     "id": "obj-68"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2610,
      384,
      77,
      22
     ],
     "id": "obj-69"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      2500,
      414,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1300,
      322,
      60,
      22
     ],
     "minimum": 0,
     "maximum": 3000,
     "id": "obj-70"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend safelo",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2500,
      444,
      96,
      22
     ],
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2500,
      474,
      65,
      22
     ],
     "id": "obj-72"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2720,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1365,
      324,
      20,
      20
     ],
     "id": "obj-73",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 1700",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2720,
      324,
      115,
      22
     ],
     "id": "obj-74"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2850,
      324,
      90,
      22
     ],
     "id": "obj-75"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_safehi",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2880,
      354,
      102,
      22
     ],
     "id": "obj-76"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2880,
      384,
      77,
      22
     ],
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      2720,
      414,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1385,
      322,
      60,
      22
     ],
     "minimum": 0,
     "maximum": 3000,
     "id": "obj-78"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend safehi",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2720,
      444,
      96,
      22
     ],
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2720,
      474,
      65,
      22
     ],
     "id": "obj-80"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "步伐 %",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      460,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1460,
      324,
      70,
      20
     ],
     "id": "obj-81",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 10",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      460,
      324,
      102,
      22
     ],
     "id": "obj-82"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      570,
      324,
      90,
      22
     ],
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      460,
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1530,
      322,
      60,
      22
     ],
     "minimum": 0,
     "maximum": 100,
     "id": "obj-84"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend steplo",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      460,
      384,
      96,
      22
     ],
     "id": "obj-85"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      460,
      414,
      65,
      22
     ],
     "id": "obj-86"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      680,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1595,
      324,
      20,
      20
     ],
     "id": "obj-87",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 25",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      680,
      324,
      102,
      22
     ],
     "id": "obj-88"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      790,
      324,
      90,
      22
     ],
     "id": "obj-89"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      680,
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1615,
      322,
      60,
      22
     ],
     "minimum": 0,
     "maximum": 100,
     "id": "obj-90"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend stephi",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      680,
      384,
      96,
      22
     ],
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      680,
      414,
      65,
      22
     ],
     "id": "obj-92"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "填滿時速度 mm/s",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      900,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      412,
      120,
      20
     ],
     "id": "obj-93",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 0.4",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      900,
      324,
      109,
      22
     ],
     "id": "obj-94"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1010,
      324,
      90,
      22
     ],
     "id": "obj-95"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      900,
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1330,
      410,
      60,
      22
     ],
     "minimum": 0.05,
     "id": "obj-96"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend vmin",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      900,
      384,
      84,
      22
     ],
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      900,
      414,
      65,
      22
     ],
     "id": "obj-98"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1120,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1395,
      412,
      20,
      20
     ],
     "id": "obj-99",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 10",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1120,
      324,
      102,
      22
     ],
     "id": "obj-100"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1230,
      324,
      90,
      22
     ],
     "id": "obj-101"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1120,
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1415,
      410,
      60,
      22
     ],
     "minimum": 0.1,
     "maximum": 11,
     "id": "obj-102"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend vmax",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1120,
      384,
      84,
      22
     ],
     "id": "obj-103"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1120,
      414,
      65,
      22
     ],
     "id": "obj-104"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "k（每 1 rpm 幾 mm/s）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      768,
      150,
      20
     ],
     "id": "obj-105",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1450,
      324,
      90,
      22
     ],
     "id": "obj-106"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_k",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1450,
      354,
      71,
      22
     ],
     "id": "obj-107"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1450,
      384,
      77,
      22
     ],
     "id": "obj-108"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1340,
      414,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      764,
      766,
      80,
      22
     ],
     "id": "obj-109"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend k",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1340,
      444,
      65,
      22
     ],
     "id": "obj-110"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1340,
      474,
      65,
      22
     ],
     "id": "obj-111"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "固定 rpm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1560,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1490,
      384,
      70,
      20
     ],
     "id": "obj-112",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 100",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1560,
      324,
      109,
      22
     ],
     "id": "obj-113"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1670,
      324,
      90,
      22
     ],
     "id": "obj-114"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1560,
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1560,
      382,
      60,
      22
     ],
     "minimum": 1,
     "maximum": 600,
     "id": "obj-115"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend fixrpm",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1560,
      384,
      96,
      22
     ],
     "id": "obj-116"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1560,
      414,
      65,
      22
     ],
     "id": "obj-117"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "速度",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1780,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      384,
      40,
      20
     ],
     "id": "obj-118",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1780,
      324,
      96,
      22
     ],
     "id": "obj-119"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_resend",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1890,
      324,
      90,
      22
     ],
     "id": "obj-120"
    }
   },
   {
    "box": {
     "maxclass": "umenu",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "int",
      "",
      ""
     ],
     "parameter_enable": 0,
     "items": [
      "填滿間隔慢慢走",
      ",",
      "固定",
      "rpm",
      "走完就停",
      ",",
      "快慢交替（預設）"
     ],
     "patching_rect": [
      1780,
      354,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1250,
      382,
      220,
      22
     ],
     "id": "obj-121"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend speedmode",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1780,
      384,
      115,
      22
     ],
     "id": "obj-122"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1780,
      414,
      65,
      22
     ],
     "id": "obj-123"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "上下反過來（備用）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2000,
      300,
      216,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1578,
      264,
      200,
      20
     ],
     "id": "obj-124",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess set 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2000,
      324,
      96,
      22
     ],
     "id": "obj-125"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2000,
      354,
      24,
      24
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      1550,
      262,
      22,
      22
     ],
     "id": "obj-126",
     "bgcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "uncheckedcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "checkedcolor": [
      0.1,
      0.45,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend flip",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2000,
      384,
      84,
      22
     ],
     "id": "obj-127"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2000,
      414,
      65,
      22
     ],
     "id": "obj-128"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "k、「展覽模式」、資料滑桿也會被 node 改：量到 k、按停止或故障、破碎度或假數據換值時 node 用 set 更新面板。目標深度的上限跟著機台的行程上限（r lift_d_travel → maximum）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2220,
      324,
      260,
      94.0
     ],
     "fontsize": 12,
     "id": "obj-129"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_lift_eff",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2220,
      70,
      90,
      22
     ],
     "id": "obj-130"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend eff",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2220,
      100,
      77,
      22
     ],
     "id": "obj-131"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2220,
      130,
      65,
      22
     ],
     "id": "obj-132"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "主控的破碎度（走法 C）：指揮每 10 秒送一次；只開這個視窗時沒有",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2220,
      160,
      260,
      40.0
     ],
     "fontsize": 12,
     "id": "obj-133"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "② 按鈕：按下 → t b → 指令 → s lift_in。空白鍵也是停止。reset 只在 FAULT 時、5 秒內按兩次才送（cl_lift.js 判斷）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      520,
      1100,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-134"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "備用：連 stomach.local",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      20,
      545,
      140,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1020,
      106,
      160,
      22
     ],
     "id": "obj-135"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      577,
      27,
      22
     ],
     "id": "obj-136"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "stomach",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      607,
      65,
      22
     ],
     "id": "obj-137"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      637,
      65,
      22
     ],
     "id": "obj-138"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "連這個 IP",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      170,
      545,
      130,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      810,
      105,
      110,
      24
     ],
     "bgcolor": [
      0.85,
      0.45,
      0.1,
      1.0
     ],
     "textcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "textoncolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "fontface": 1,
     "id": "obj-139"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      170,
      579,
      27,
      22
     ],
     "id": "obj-140"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "useip",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      170,
      609,
      51,
      22
     ],
     "id": "obj-141"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      170,
      639,
      65,
      22
     ],
     "id": "obj-142"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "前往",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      320,
      545,
      130,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      390,
      187,
      80,
      26
     ],
     "bgcolor": [
      0.2,
      0.42,
      0.75,
      1.0
     ],
     "textcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "textoncolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "fontface": 1,
     "id": "obj-143"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      320,
      579,
      27,
      22
     ],
     "id": "obj-144"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "go",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      320,
      609,
      40,
      22
     ],
     "id": "obj-145"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      320,
      639,
      65,
      22
     ],
     "id": "obj-146"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "+50 ↓",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      470,
      545,
      60,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      476,
      187,
      46,
      26
     ],
     "id": "obj-147"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      470,
      579,
      27,
      22
     ],
     "id": "obj-148"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "nudge 50",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      470,
      609,
      72,
      22
     ],
     "id": "obj-149"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      470,
      639,
      65,
      22
     ],
     "id": "obj-150"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "-50 ↑",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      545,
      545,
      60,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      526,
      187,
      46,
      26
     ],
     "id": "obj-151"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      545,
      579,
      27,
      22
     ],
     "id": "obj-152"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "nudge -50",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      545,
      609,
      79,
      22
     ],
     "id": "obj-153"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      545,
      639,
      65,
      22
     ],
     "id": "obj-154"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "清除故障 reset",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      920,
      545,
      130,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1046,
      432,
      140,
      22
     ],
     "bgcolor": [
      0.95,
      0.85,
      0.82,
      1.0
     ],
     "id": "obj-155"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      920,
      577,
      27,
      22
     ],
     "id": "obj-156"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "reset",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      920,
      607,
      51,
      22
     ],
     "id": "obj-157"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      920,
      637,
      65,
      22
     ],
     "id": "obj-158"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "停止（空白鍵）",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1080,
      545,
      160,
      40
     ],
     "presentation": 1,
     "presentation_rect": [
      10,
      328,
      560,
      50
     ],
     "bgcolor": [
      0.78,
      0.16,
      0.12,
      1.0
     ],
     "bgoncolor": [
      0.55,
      0.1,
      0.08,
      1.0
     ],
     "textcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "textoncolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "fontsize": 20.0,
     "fontface": 1,
     "id": "obj-159"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "key",
     "numinlets": 0,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      1260,
      545,
      27,
      22
     ],
     "id": "obj-160"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "sel 32",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1260,
      575,
      46,
      22
     ],
     "id": "obj-161"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1080,
      605,
      27,
      22
     ],
     "id": "obj-162"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "stop",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1080,
      635,
      44,
      22
     ],
     "id": "obj-163"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1080,
      665,
      65,
      22
     ],
     "id": "obj-164"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 192 168 0 5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1340,
      545,
      134,
      22
     ],
     "id": "obj-165"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_ip",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1492,
      545,
      77,
      22
     ],
     "id": "obj-166"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "unpack i i i i",
     "numinlets": 1,
     "numoutlets": 4,
     "outlettype": [
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      1340,
      575,
      177,
      22
     ],
     "id": "obj-167"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 192 168 0 5",
     "numinlets": 4,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1340,
      637,
      177,
      22
     ],
     "id": "obj-168"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1340,
      606,
      50,
      22
     ],
     "parameter_enable": 0,
     "minimum": 0,
     "maximum": 255,
     "presentation": 1,
     "presentation_rect": [
      620,
      106,
      42,
      22
     ],
     "id": "obj-169"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1395,
      606,
      50,
      22
     ],
     "parameter_enable": 0,
     "minimum": 0,
     "maximum": 255,
     "presentation": 1,
     "presentation_rect": [
      666,
      106,
      42,
      22
     ],
     "id": "obj-170"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1450,
      606,
      50,
      22
     ],
     "parameter_enable": 0,
     "minimum": 0,
     "maximum": 255,
     "presentation": 1,
     "presentation_rect": [
      712,
      106,
      42,
      22
     ],
     "id": "obj-171"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1505,
      606,
      50,
      22
     ],
     "parameter_enable": 0,
     "minimum": 0,
     "maximum": 255,
     "presentation": 1,
     "presentation_rect": [
      758,
      106,
      42,
      22
     ],
     "id": "obj-172"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend ip",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1340,
      667,
      71,
      22
     ],
     "id": "obj-173"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1340,
      697,
      65,
      22
     ],
     "id": "obj-174"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "欄位名稱（只在編輯畫面）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1600,
      545,
      180,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-175"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "keys state pos_mm",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1600,
      569,
      200,
      22
     ],
     "id": "obj-176"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1600,
      599,
      65,
      22
     ],
     "id": "obj-177"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "機台的欄位名稱不同時，改這格再點",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1600,
      629,
      220,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-178"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_patcher",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1860,
      545,
      96,
      22
     ],
     "id": "obj-179"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1860,
      575,
      77,
      22
     ],
     "id": "obj-180"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadbang",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2000,
      545,
      70,
      22
     ],
     "id": "obj-181"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2000,
      575,
      40,
      22
     ],
     "id": "obj-182"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lift_isopen",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2000,
      605,
      110,
      22
     ],
     "id": "obj-183"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "closebang",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2120,
      545,
      70,
      22
     ],
     "id": "obj-184"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "0",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2120,
      575,
      40,
      22
     ],
     "id": "obj-185"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lift_isopen",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2120,
      605,
      110,
      22
     ],
     "id": "obj-186"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r cl_lift_ping",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2000,
      645,
      100,
      22
     ],
     "id": "obj-187"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "1",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2000,
      675,
      40,
      22
     ],
     "id": "obj-188"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_lift_isopen",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2000,
      705,
      110,
      22
     ],
     "id": "obj-189"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "連本機模擬機台",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2260,
      545,
      220,
      28
     ],
     "presentation": 1,
     "presentation_rect": [
      620,
      224,
      220,
      26
     ],
     "bgcolor": [
      0.18,
      0.55,
      0.27,
      1.0
     ],
     "fontsize": 14.0,
     "textcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "textoncolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "fontface": 1,
     "id": "obj-190"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      2490,
      583,
      40,
      22
     ],
     "id": "obj-191"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "script start",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2570,
      613,
      100,
      22
     ],
     "id": "obj-192"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "node.script cl_liftsim_bg.js @autostart 0 @restart 0 @watch 0",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      2570,
      643,
      392,
      22
     ],
     "id": "obj-193"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "mock",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2490,
      613,
      44,
      22
     ],
     "id": "obj-194"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2490,
      643,
      65,
      22
     ],
     "id": "obj-195"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "看模擬網頁",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2980,
      545,
      120,
      28
     ],
     "presentation": 1,
     "presentation_rect": [
      850,
      224,
      120,
      26
     ],
     "bgcolor": [
      0.84,
      0.94,
      0.85,
      1.0
     ],
     "textcolor": [
      0.1,
      0.4,
      0.18,
      1.0
     ],
     "textoncolor": [
      0.1,
      0.4,
      0.18,
      1.0
     ],
     "id": "obj-196"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3110,
      583,
      27,
      22
     ],
     "id": "obj-197"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "script start",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3110,
      613,
      100,
      22
     ],
     "id": "obj-198"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "node.script cl_liftsim.js @autostart 0 @restart 0 @watch 0",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      3110,
      643,
      373,
      22
     ],
     "id": "obj-199"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_local",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2490,
      545,
      84,
      22
     ],
     "id": "obj-200"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_web",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      3110,
      545,
      71,
      22
     ],
     "id": "obj-201"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route status",
     "numinlets": 2,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      2260,
      679,
      84,
      22
     ],
     "id": "obj-202"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2260,
      709,
      77,
      22
     ],
     "id": "obj-203"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "（正式運作不用按這區；接真的機台用上面橘色 A 區）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2260,
      739,
      460,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      620,
      252,
      560,
      20
     ],
     "id": "obj-204",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "③ node.script：cl_lift.js 負責連線、輪詢（兼心跳）、節流、量速度、展覽模式、開閉館、寫紀錄檔。回報經 route 送到 lift_d_*。ready 時讓面板數字再送一次，並送 liftask 給主控的 cl_hours.js（問現在開館還是閉館）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      780,
      1500,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-205",
     "fontface": 1
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_in",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      805,
      65,
      22
     ],
     "id": "obj-206"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "node.script cl_lift.js @autostart 1",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      835,
      228,
      22
     ],
     "id": "obj-207"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route connected state pos speed error fault raw note ready",
     "numinlets": 2,
     "numoutlets": 10,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      20,
      865,
      1272,
      22
     ],
     "id": "obj-208"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_connected",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      20,
      905,
      130,
      22
     ],
     "id": "obj-209"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_state",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      160,
      905,
      130,
      22
     ],
     "id": "obj-210"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_pos",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      300,
      905,
      130,
      22
     ],
     "id": "obj-211"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_speed",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      440,
      905,
      130,
      22
     ],
     "id": "obj-212"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_error",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      580,
      905,
      130,
      22
     ],
     "id": "obj-213"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_fault",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      720,
      905,
      130,
      22
     ],
     "id": "obj-214"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_raw",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      860,
      905,
      130,
      22
     ],
     "id": "obj-215"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_note",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1000,
      905,
      130,
      22
     ],
     "id": "obj-216"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b b",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1140,
      905,
      50,
      22
     ],
     "id": "obj-217"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_resend",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1140,
      995,
      90,
      22
     ],
     "id": "obj-218"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "liftask",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1200,
      935,
      65,
      22
     ],
     "id": "obj-219"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s cl_hours",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1200,
      965,
      71,
      22
     ],
     "id": "obj-220"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route move auto_target sent logfile countdown k auto data host safelo safehi",
     "numinlets": 2,
     "numoutlets": 12,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      1280,
      945,
      1552,
      22
     ],
     "id": "obj-221"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_move",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1280,
      985,
      130,
      22
     ],
     "id": "obj-222"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_auto_target",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1420,
      985,
      134,
      22
     ],
     "id": "obj-223"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_sent",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1560,
      985,
      130,
      22
     ],
     "id": "obj-224"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_logfile",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1700,
      985,
      130,
      22
     ],
     "id": "obj-225"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_countdown",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1840,
      985,
      130,
      22
     ],
     "id": "obj-226"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_k",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      1980,
      985,
      130,
      22
     ],
     "id": "obj-227"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_auto",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2120,
      985,
      130,
      22
     ],
     "id": "obj-228"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_data",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2260,
      985,
      130,
      22
     ],
     "id": "obj-229"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_host",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2400,
      985,
      130,
      22
     ],
     "id": "obj-230"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_safelo",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2540,
      985,
      130,
      22
     ],
     "id": "obj-231"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_safehi",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2680,
      985,
      130,
      22
     ],
     "id": "obj-232"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route homed moving target_mm travel proto fw mode eff range ip lamp lampcolor lamptext bar",
     "numinlets": 2,
     "numoutlets": 15,
     "outlettype": [
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      "",
      ""
     ],
     "patching_rect": [
      2820,
      1025,
      1972,
      22
     ],
     "id": "obj-233"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_homed",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2820,
      1065,
      130,
      22
     ],
     "id": "obj-234"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_moving",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2960,
      1065,
      130,
      22
     ],
     "id": "obj-235"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_target_mm",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3100,
      1065,
      130,
      22
     ],
     "id": "obj-236"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_travel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3240,
      1065,
      130,
      22
     ],
     "id": "obj-237"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_proto",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3380,
      1065,
      130,
      22
     ],
     "id": "obj-238"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_fw",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3520,
      1065,
      130,
      22
     ],
     "id": "obj-239"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_mode",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3660,
      1065,
      130,
      22
     ],
     "id": "obj-240"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_eff",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3800,
      1065,
      130,
      22
     ],
     "id": "obj-241"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_range",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      3940,
      1065,
      130,
      22
     ],
     "id": "obj-242"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_ip",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      4080,
      1065,
      130,
      22
     ],
     "id": "obj-243"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_lamp",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      4220,
      1065,
      130,
      22
     ],
     "id": "obj-244"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_lampcolor",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      4360,
      1065,
      130,
      22
     ],
     "id": "obj-245"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_lamptext",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      4500,
      1065,
      130,
      22
     ],
     "id": "obj-246"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_bar",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      4640,
      1065,
      130,
      22
     ],
     "id": "obj-247"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "print lift_other",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      4780,
      1105,
      109,
      22
     ],
     "id": "obj-248"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "④ 顯示：r lift_d_* → set → 面板",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1130,
      600,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-249"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "已連線",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1155,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1020,
      280,
      48,
      20
     ],
     "id": "obj-250",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_connected",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1179,
      121,
      22
     ],
     "id": "obj-251"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1209,
      77,
      22
     ],
     "id": "obj-252"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1239,
      24,
      24
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      1070,
      278,
      24,
      24
     ],
     "id": "obj-253",
     "bgcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "uncheckedcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "checkedcolor": [
      0.1,
      0.45,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "現在連到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      220,
      1155,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      280,
      60,
      20
     ],
     "id": "obj-254",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_host",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1179,
      90,
      22
     ],
     "id": "obj-255"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1209,
      77,
      22
     ],
     "id": "obj-256"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1239,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      676,
      278,
      330,
      24
     ],
     "id": "obj-257",
     "bgcolor": [
      1.0,
      0.96,
      0.7,
      1.0
     ],
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "fontface": 1,
     "fontsize": 13.0
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "狀態",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420,
      1155,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      322,
      40,
      20
     ],
     "id": "obj-258",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_state",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1179,
      96,
      22
     ],
     "id": "obj-259"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1209,
      77,
      22
     ],
     "id": "obj-260"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1239,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      654,
      320,
      110,
      22
     ],
     "id": "obj-261"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "深度 mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      620,
      1155,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      774,
      322,
      60,
      20
     ],
     "id": "obj-262",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_pos",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1179,
      84,
      22
     ],
     "id": "obj-263"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1209,
      77,
      22
     ],
     "id": "obj-264"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      620,
      1239,
      70,
      22
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      834,
      320,
      70,
      22
     ],
     "id": "obj-265"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "速度 mm/s",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      820,
      1155,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      914,
      322,
      70,
      20
     ],
     "id": "obj-266",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_speed",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      1179,
      96,
      22
     ],
     "id": "obj-267"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      1209,
      77,
      22
     ],
     "id": "obj-268"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      820,
      1239,
      70,
      22
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      984,
      320,
      70,
      22
     ],
     "id": "obj-269"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "回零",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1020,
      1155,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      350,
      40,
      20
     ],
     "id": "obj-270",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_homed",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      1179,
      96,
      22
     ],
     "id": "obj-271"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      1209,
      77,
      22
     ],
     "id": "obj-272"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      1239,
      24,
      24
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      654,
      348,
      24,
      24
     ],
     "id": "obj-273",
     "bgcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "uncheckedcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "checkedcolor": [
      0.1,
      0.45,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "移動中",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1220,
      1155,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      690,
      350,
      50,
      20
     ],
     "id": "obj-274",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_moving",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      1179,
      102,
      22
     ],
     "id": "obj-275"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      1209,
      77,
      22
     ],
     "id": "obj-276"
    }
   },
   {
    "box": {
     "maxclass": "toggle",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      1239,
      24,
      24
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      740,
      348,
      24,
      24
     ],
     "id": "obj-277",
     "bgcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "uncheckedcolor": [
      1.0,
      1.0,
      1.0,
      1.0
     ],
     "checkedcolor": [
      0.1,
      0.45,
      0.85,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "目標 mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1315,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      774,
      350,
      60,
      20
     ],
     "id": "obj-278",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_target_mm",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1339,
      121,
      22
     ],
     "id": "obj-279"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1369,
      77,
      22
     ],
     "id": "obj-280"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      1399,
      70,
      22
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      834,
      348,
      70,
      22
     ],
     "id": "obj-281"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "行程上限 mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      220,
      1315,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      914,
      350,
      80,
      20
     ],
     "id": "obj-282",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_travel",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1339,
      102,
      22
     ],
     "id": "obj-283"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1369,
      77,
      22
     ],
     "id": "obj-284"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      220,
      1399,
      70,
      22
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      994,
      348,
      70,
      22
     ],
     "id": "obj-285"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "協議",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420,
      1315,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      378,
      40,
      20
     ],
     "id": "obj-286",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_proto",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1339,
      96,
      22
     ],
     "id": "obj-287"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1369,
      77,
      22
     ],
     "id": "obj-288"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      420,
      1399,
      70,
      22
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      654,
      376,
      50,
      22
     ],
     "id": "obj-289"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "韌體",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      620,
      1315,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      714,
      378,
      40,
      20
     ],
     "id": "obj-290",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_fw",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1339,
      77,
      22
     ],
     "id": "obj-291"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1369,
      77,
      22
     ],
     "id": "obj-292"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1399,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      754,
      376,
      90,
      22
     ],
     "id": "obj-293"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "模式",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      820,
      1315,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      854,
      378,
      40,
      20
     ],
     "id": "obj-294",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_mode",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      1339,
      90,
      22
     ],
     "id": "obj-295"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      1369,
      77,
      22
     ],
     "id": "obj-296"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      1399,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      894,
      376,
      100,
      22
     ],
     "id": "obj-297"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "錯誤（指令沒被接受）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1020,
      1315,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      406,
      140,
      20
     ],
     "id": "obj-298",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_error",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      1339,
      96,
      22
     ],
     "id": "obj-299"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      1369,
      77,
      22
     ],
     "id": "obj-300"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      1399,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      754,
      404,
      432,
      22
     ],
     "id": "obj-301",
     "bgcolor": [
      1.0,
      0.9,
      0.88,
      1.0
     ],
     "textcolor": [
      0.45,
      0.05,
      0.02,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "故障（裝置已停下）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1220,
      1315,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      434,
      140,
      20
     ],
     "id": "obj-302",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_fault",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      1339,
      96,
      22
     ],
     "id": "obj-303"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      1369,
      77,
      22
     ],
     "id": "obj-304"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      1399,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      754,
      432,
      282,
      22
     ],
     "id": "obj-305",
     "bgcolor": [
      1.0,
      0.9,
      0.88,
      1.0
     ],
     "textcolor": [
      0.45,
      0.05,
      0.02,
      1.0
     ],
     "fontface": 1
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "最近回應",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1475,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      484,
      70,
      20
     ],
     "id": "obj-306",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_raw",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1499,
      84,
      22
     ],
     "id": "obj-307"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1529,
      77,
      22
     ],
     "id": "obj-308"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1559,
      180,
      36
     ],
     "presentation": 1,
     "presentation_rect": [
      684,
      482,
      502,
      36
     ],
     "id": "obj-309"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "訊息",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      220,
      1475,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      524,
      40,
      20
     ],
     "id": "obj-310",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_note",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1499,
      90,
      22
     ],
     "id": "obj-311"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1529,
      77,
      22
     ],
     "id": "obj-312"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1559,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      654,
      522,
      532,
      22
     ],
     "id": "obj-313"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "上一段",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420,
      1475,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      740,
      50,
      20
     ],
     "id": "obj-314",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_move",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1499,
      90,
      22
     ],
     "id": "obj-315"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1529,
      77,
      22
     ],
     "id": "obj-316"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1559,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      664,
      738,
      522,
      22
     ],
     "id": "obj-317"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "破碎度（主控送來）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      620,
      1475,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      182,
      150,
      20
     ],
     "id": "obj-318",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_eff",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1499,
      84,
      22
     ],
     "id": "obj-319"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1529,
      77,
      22
     ],
     "id": "obj-320"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      620,
      1559,
      70,
      22
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "presentation": 1,
     "presentation_rect": [
      1360,
      180,
      60,
      22
     ],
     "id": "obj-321"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "範圍與步伐",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      820,
      1475,
      198,
      22.0
     ],
     "fontsize": 12,
     "id": "obj-322"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_range",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      1499,
      96,
      22
     ],
     "id": "obj-323"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      1529,
      77,
      22
     ],
     "id": "obj-324"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      1559,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1210,
      350,
      576,
      22
     ],
     "id": "obj-325"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "這次目標",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1020,
      1475,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      446,
      70,
      20
     ],
     "id": "obj-326",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_auto_target",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      1499,
      134,
      22
     ],
     "id": "obj-327"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      1529,
      77,
      22
     ],
     "id": "obj-328"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      1559,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1280,
      444,
      506,
      22
     ],
     "id": "obj-329"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "送出指令",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1220,
      1475,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      474,
      70,
      20
     ],
     "id": "obj-330",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_sent",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      1499,
      90,
      22
     ],
     "id": "obj-331"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      1529,
      77,
      22
     ],
     "id": "obj-332"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      1559,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      1280,
      472,
      506,
      22
     ],
     "id": "obj-333"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "紀錄檔",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1635,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      502,
      70,
      20
     ],
     "id": "obj-334",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_logfile",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1659,
      109,
      22
     ],
     "id": "obj-335"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1689,
      77,
      22
     ],
     "id": "obj-336"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1719,
      180,
      36
     ],
     "presentation": 1,
     "presentation_rect": [
      1280,
      500,
      506,
      36
     ],
     "id": "obj-337"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "④b 簡單畫面：目前位置（大字、位置條）、目前速度、燈號、下一段倒數、最近一則訊息",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1790,
      900,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-338"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_pos",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1815,
      84,
      22
     ],
     "id": "obj-339"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      1845,
      77,
      22
     ],
     "id": "obj-340"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      20,
      1875,
      170,
      56
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "fontsize": 40.0,
     "fontface": 1,
     "presentation": 1,
     "presentation_rect": [
      56,
      62,
      170,
      56
     ],
     "id": "obj-341"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_speed",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1815,
      96,
      22
     ],
     "id": "obj-342"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1845,
      77,
      22
     ],
     "id": "obj-343"
    }
   },
   {
    "box": {
     "maxclass": "flonum",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      220,
      1875,
      110,
      46
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "fontsize": 30.0,
     "fontface": 1,
     "presentation": 1,
     "presentation_rect": [
      310,
      66,
      110,
      46
     ],
     "numdecimalplaces": 1,
     "id": "obj-344"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_countdown",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1815,
      121,
      22
     ],
     "id": "obj-345"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      1845,
      77,
      22
     ],
     "id": "obj-346"
    }
   },
   {
    "box": {
     "maxclass": "number",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      420,
      1875,
      48,
      22
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "fontsize": 13.0,
     "fontface": 1,
     "presentation": 1,
     "presentation_rect": [
      160,
      252,
      48,
      22
     ],
     "id": "obj-347"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "thispatcher",
     "numinlets": 1,
     "numoutlets": 2,
     "outlettype": [
      "",
      ""
     ],
     "patching_rect": [
      1600,
      1915,
      77,
      22
     ],
     "id": "obj-348"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "進階 ▸",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1600,
      1815,
      76,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      410,
      6,
      76,
      24
     ],
     "bgcolor": [
      0.85,
      0.87,
      0.9,
      1.0
     ],
     "id": "obj-349"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "window size 110 40 1910 870, window exec",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1600,
      1855,
      296,
      22
     ],
     "id": "obj-350"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "收起",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      1950,
      1815,
      76,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      492,
      6,
      76,
      24
     ],
     "bgcolor": [
      0.85,
      0.87,
      0.9,
      1.0
     ],
     "id": "obj-351"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "window size 1320 40 1910 472, window exec",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1950,
      1855,
      303,
      22
     ],
     "id": "obj-352"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "歸零（到頂）",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2300,
      1815,
      130,
      30
     ],
     "presentation": 1,
     "presentation_rect": [
      56,
      288,
      160,
      30
     ],
     "bgcolor": [
      0.85,
      0.87,
      0.9,
      1.0
     ],
     "id": "obj-353"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2300,
      1855,
      27,
      22
     ],
     "id": "obj-354"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "totop",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2300,
      1885,
      51,
      22
     ],
     "id": "obj-355"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2300,
      1915,
      65,
      22
     ],
     "id": "obj-356"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "到底部（1750）",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      2460,
      1815,
      130,
      30
     ],
     "presentation": 1,
     "presentation_rect": [
      224,
      288,
      160,
      30
     ],
     "bgcolor": [
      0.85,
      0.87,
      0.9,
      1.0
     ],
     "id": "obj-357"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "t b",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2460,
      1855,
      27,
      22
     ],
     "id": "obj-358"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "tobottom",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      2460,
      1885,
      72,
      22
     ],
     "id": "obj-359"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_in",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      2460,
      1915,
      65,
      22
     ],
     "id": "obj-360"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_bar",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1815,
      84,
      22
     ],
     "id": "obj-361"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1845,
      77,
      22
     ],
     "id": "obj-362"
    }
   },
   {
    "box": {
     "maxclass": "slider",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      1875,
      24,
      100
     ],
     "parameter_enable": 0,
     "ignoreclick": 1,
     "floatoutput": 1,
     "size": 1.0,
     "orientation": 2,
     "knobcolor": [
      0.2,
      0.42,
      0.75,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      14,
      62,
      24,
      196
     ],
     "id": "obj-363"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_lampcolor",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      760,
      1815,
      121,
      22
     ],
     "id": "obj-364"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend bgfillcolor",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      760,
      1845,
      128,
      22
     ],
     "id": "obj-365"
    }
   },
   {
    "box": {
     "maxclass": "panel",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      760,
      1875,
      40,
      40
     ],
     "ignoreclick": 1,
     "mode": 0,
     "border": 0,
     "rounded": 20,
     "bgfillcolor_type": "color",
     "bgfillcolor_color": [
      0.62,
      0.62,
      0.62,
      1.0
     ],
     "bgfillcolor": [
      0.62,
      0.62,
      0.62,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      56,
      128,
      40,
      40
     ],
     "id": "obj-366"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_lamptext",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      940,
      1815,
      115,
      22
     ],
     "id": "obj-367"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      940,
      1845,
      77,
      22
     ],
     "id": "obj-368"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "沒連上機台",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      940,
      1875,
      300,
      22.0
     ],
     "fontsize": 16.0,
     "fontface": 1,
     "textcolor": [
      0.1,
      0.1,
      0.1,
      1.0
     ],
     "presentation": 1,
     "presentation_rect": [
      104,
      134,
      466,
      28
     ],
     "id": "obj-369"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "r lift_d_note",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      1815,
      90,
      22
     ],
     "id": "obj-370"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend set",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      1845,
      77,
      22
     ],
     "id": "obj-371"
    }
   },
   {
    "box": {
     "maxclass": "message",
     "text": "",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1270,
      1875,
      300,
      36
     ],
     "presentation": 1,
     "presentation_rect": [
      10,
      386,
      560,
      36
     ],
     "id": "obj-372"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "⑤ 只在面板出現的標題、說明與底色區塊（panel，墊在最下層）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2010,
      600,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-373"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "吊件　空白鍵＝停止",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      2035,
      300,
      26.5
     ],
     "fontsize": 15,
     "presentation": 1,
     "presentation_rect": [
      10,
      8,
      300,
      22
     ],
     "fontface": 1,
     "id": "obj-374",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "頂",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      2067.5,
      300,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      10,
      40,
      36,
      20
     ],
     "id": "obj-375",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "底",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      2095.5,
      300,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      10,
      260,
      36,
      20
     ],
     "id": "obj-376",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "目前位置（深度）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      2123.5,
      300,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      56,
      40,
      160,
      20
     ],
     "id": "obj-377",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      2151.5,
      300,
      26.5
     ],
     "fontsize": 15,
     "presentation": 1,
     "presentation_rect": [
      230,
      92,
      40,
      22
     ],
     "id": "obj-378",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "目前速度",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      2184.0,
      300,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      310,
      40,
      120,
      20
     ],
     "id": "obj-379",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "mm/s",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      2212.0,
      300,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      424,
      84,
      150,
      22
     ],
     "id": "obj-380",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "下一段",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      2240.0,
      300,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      108,
      254,
      50,
      20
     ],
     "id": "obj-381",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "秒後（展覽模式）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1340,
      2268.0,
      300,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      212,
      254,
      160,
      20
     ],
     "id": "obj-382",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Culture Loop 吊件控制（穀米機台，韌體 0.3.1）　v1.19（2026-12-09 展場）：進階",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2035,
      700,
      28.0
     ],
     "fontsize": 16,
     "presentation": 1,
     "presentation_rect": [
      610,
      8,
      1180,
      24
     ],
     "textcolor": [
      0.95,
      0.95,
      0.95,
      1.0
     ],
     "fontface": 1,
     "id": "obj-384"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "空白鍵＝停止。軟體停不了，請現場切斷裝置電源（重新上電後裝置會自己往上回零）。",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2069.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      610,
      32,
      1180,
      20
     ],
     "textcolor": [
      1.0,
      0.8,
      0.75,
      1.0
     ],
     "id": "obj-385"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "① 連線：A、B 選一種",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2097.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      56,
      300,
      20
     ],
     "fontface": 1,
     "id": "obj-386",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "A　真的機台：填控制板的 IP，按「連這個 IP」",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2125.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      620,
      82,
      560,
      20
     ],
     "textcolor": [
      0.6,
      0.28,
      0.02,
      1.0
     ],
     "fontface": 1,
     "id": "obj-387"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "展場的控制板是 192.168.0.5（12/8），和 Mac mini 接館方同一台路由器（gmap2.4G 01）。IP 換了就填新的、按「連這個 IP」，會記住。stomach.local 在展場找不到，只當備用。同一台機台只能有一個程式連。",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2153.0,
      700,
      40.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      620,
      134,
      560,
      56
     ],
     "id": "obj-388",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "B　沒有機台時測試：連到這台電腦裡的模擬機台",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2199.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      620,
      202,
      560,
      20
     ],
     "textcolor": [
      0.1,
      0.4,
      0.18,
      1.0
     ],
     "fontface": 1,
     "id": "obj-389"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "reset：現場確認沒卡住後 5 秒內按兩次，送了會回零",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2227.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      754,
      458,
      432,
      20
     ],
     "id": "obj-390",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "② 手動（深度往下為正，0 是最頂端）：目標、rpm、acc、前往在左邊簡單畫面",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2255.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      560,
      576,
      20
     ],
     "fontface": 1,
     "id": "obj-391",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "rpm 平常用 220 以下（約 8.6 mm/s），最多 256（超過自動壓到 256）。目標夾在安全範圍裡",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2283.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      616,
      576,
      20
     ],
     "id": "obj-392",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "③ 量速度：走遠一點、維持最高速 2 秒以上，停下後自動算 k",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2311.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      614,
      714,
      560,
      20
     ],
     "fontface": 1,
     "id": "obj-393",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "預設 0.0393，可以手動改",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2339.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      850,
      768,
      200,
      20
     ],
     "id": "obj-394",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "④ 展覽模式：跟著聲音的破碎度升降（開關在左邊簡單畫面）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2367.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      56,
      560,
      20
     ],
     "fontface": 1,
     "id": "obj-395",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "展覽模式的開關會記住：Max 重開後照重開前的狀態。閉館自動停下，開館自己重新開始。",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2395.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      116,
      576,
      20
     ],
     "id": "obj-396",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "每 10 秒更新；只開這個視窗時沒有，改用滑桿",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2423.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1426,
      182,
      360,
      20
     ],
     "id": "obj-397",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "破碎度越高，吊件越高。範圍是安全範圍（mm，預設 100 到 1700），步伐是行程上限的百分比。機台回零完成（READY）前不送目標。\n「快慢交替」（預設）：一段走完停 4 到 15 秒就走下一段；破碎度越高走得越快（0.6 mm/s 到 220 rpm，約 8.6 mm/s），離資料值很遠時快速追上；每段至少 150 mm，不會短距離來回。間隔、每段停、填滿時速度只用在另外兩種。\n「填滿間隔慢慢走」：每「間隔」秒一段，照距離算 rpm。「固定 rpm 走完就停」：用固定轉速走完，等下一個間隔。\n閉館時降到安全範圍最低點（預設 1700 mm）再停，最多約 3 分鐘。假數據只用來測試。",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      2451.0,
      700,
      112.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      1210,
      548,
      576,
      170
     ],
     "id": "obj-398",
     "textcolor": [
      0.13,
      0.13,
      0.13,
      1.0
     ]
    }
   }
  ],
  "lines": [
   {
    "patchline": {
     "source": [
      "obj-6",
      0
     ],
     "destination": [
      "obj-7",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-7",
      1
     ],
     "destination": [
      "obj-8",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-4",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-5",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-8",
      0
     ],
     "destination": [
      "obj-9",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-9",
      0
     ],
     "destination": [
      "obj-10",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-10",
      0
     ],
     "destination": [
      "obj-11",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-13",
      0
     ],
     "destination": [
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-14",
      0
     ],
     "destination": [
      "obj-15",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-15",
      0
     ],
     "destination": [
      "obj-16",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-16",
      0
     ],
     "destination": [
      "obj-17",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-19",
      0
     ],
     "destination": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-20",
      0
     ],
     "destination": [
      "obj-21",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-21",
      0
     ],
     "destination": [
      "obj-22",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-22",
      0
     ],
     "destination": [
      "obj-23",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-26",
      0
     ],
     "destination": [
      "obj-27",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-25",
      0
     ],
     "destination": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-27",
      0
     ],
     "destination": [
      "obj-28",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-28",
      0
     ],
     "destination": [
      "obj-29",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-29",
      0
     ],
     "destination": [
      "obj-30",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-32",
      0
     ],
     "destination": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-33",
      0
     ],
     "destination": [
      "obj-34",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-34",
      0
     ],
     "destination": [
      "obj-35",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-35",
      0
     ],
     "destination": [
      "obj-36",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-38",
      0
     ],
     "destination": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-39",
      0
     ],
     "destination": [
      "obj-40",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-40",
      0
     ],
     "destination": [
      "obj-41",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-41",
      0
     ],
     "destination": [
      "obj-42",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-44",
      0
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-45",
      0
     ],
     "destination": [
      "obj-46",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-46",
      0
     ],
     "destination": [
      "obj-47",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-47",
      0
     ],
     "destination": [
      "obj-48",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-52",
      0
     ],
     "destination": [
      "obj-53",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-50",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-51",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-53",
      0
     ],
     "destination": [
      "obj-54",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-54",
      0
     ],
     "destination": [
      "obj-55",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-55",
      0
     ],
     "destination": [
      "obj-56",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-58",
      0
     ],
     "destination": [
      "obj-59",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-59",
      0
     ],
     "destination": [
      "obj-60",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-60",
      0
     ],
     "destination": [
      "obj-61",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-62",
      0
     ],
     "destination": [
      "obj-63",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-63",
      0
     ],
     "destination": [
      "obj-64",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-68",
      0
     ],
     "destination": [
      "obj-69",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-66",
      0
     ],
     "destination": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-67",
      0
     ],
     "destination": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-69",
      0
     ],
     "destination": [
      "obj-70",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-70",
      0
     ],
     "destination": [
      "obj-71",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-71",
      0
     ],
     "destination": [
      "obj-72",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-76",
      0
     ],
     "destination": [
      "obj-77",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-74",
      0
     ],
     "destination": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-75",
      0
     ],
     "destination": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-77",
      0
     ],
     "destination": [
      "obj-78",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-78",
      0
     ],
     "destination": [
      "obj-79",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-79",
      0
     ],
     "destination": [
      "obj-80",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-82",
      0
     ],
     "destination": [
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-83",
      0
     ],
     "destination": [
      "obj-84",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-84",
      0
     ],
     "destination": [
      "obj-85",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-85",
      0
     ],
     "destination": [
      "obj-86",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-88",
      0
     ],
     "destination": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-89",
      0
     ],
     "destination": [
      "obj-90",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-90",
      0
     ],
     "destination": [
      "obj-91",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-91",
      0
     ],
     "destination": [
      "obj-92",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-94",
      0
     ],
     "destination": [
      "obj-96",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-95",
      0
     ],
     "destination": [
      "obj-96",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-96",
      0
     ],
     "destination": [
      "obj-97",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-97",
      0
     ],
     "destination": [
      "obj-98",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-100",
      0
     ],
     "destination": [
      "obj-102",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-101",
      0
     ],
     "destination": [
      "obj-102",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-102",
      0
     ],
     "destination": [
      "obj-103",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-103",
      0
     ],
     "destination": [
      "obj-104",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-107",
      0
     ],
     "destination": [
      "obj-108",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-106",
      0
     ],
     "destination": [
      "obj-109",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-108",
      0
     ],
     "destination": [
      "obj-109",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-109",
      0
     ],
     "destination": [
      "obj-110",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-110",
      0
     ],
     "destination": [
      "obj-111",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-113",
      0
     ],
     "destination": [
      "obj-115",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-114",
      0
     ],
     "destination": [
      "obj-115",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-115",
      0
     ],
     "destination": [
      "obj-116",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-116",
      0
     ],
     "destination": [
      "obj-117",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-119",
      0
     ],
     "destination": [
      "obj-121",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-120",
      0
     ],
     "destination": [
      "obj-121",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-121",
      0
     ],
     "destination": [
      "obj-122",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-122",
      0
     ],
     "destination": [
      "obj-123",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-125",
      0
     ],
     "destination": [
      "obj-126",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-126",
      0
     ],
     "destination": [
      "obj-127",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-127",
      0
     ],
     "destination": [
      "obj-128",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-130",
      0
     ],
     "destination": [
      "obj-131",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-131",
      0
     ],
     "destination": [
      "obj-132",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-135",
      0
     ],
     "destination": [
      "obj-136",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-136",
      0
     ],
     "destination": [
      "obj-137",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-137",
      0
     ],
     "destination": [
      "obj-138",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-139",
      0
     ],
     "destination": [
      "obj-140",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-140",
      0
     ],
     "destination": [
      "obj-141",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-141",
      0
     ],
     "destination": [
      "obj-142",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-143",
      0
     ],
     "destination": [
      "obj-144",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-144",
      0
     ],
     "destination": [
      "obj-145",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-145",
      0
     ],
     "destination": [
      "obj-146",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-147",
      0
     ],
     "destination": [
      "obj-148",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-148",
      0
     ],
     "destination": [
      "obj-149",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-149",
      0
     ],
     "destination": [
      "obj-150",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-151",
      0
     ],
     "destination": [
      "obj-152",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-152",
      0
     ],
     "destination": [
      "obj-153",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-153",
      0
     ],
     "destination": [
      "obj-154",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-155",
      0
     ],
     "destination": [
      "obj-156",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-156",
      0
     ],
     "destination": [
      "obj-157",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-157",
      0
     ],
     "destination": [
      "obj-158",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-159",
      0
     ],
     "destination": [
      "obj-162",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-160",
      0
     ],
     "destination": [
      "obj-161",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-161",
      0
     ],
     "destination": [
      "obj-162",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-162",
      0
     ],
     "destination": [
      "obj-163",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-163",
      0
     ],
     "destination": [
      "obj-164",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-165",
      0
     ],
     "destination": [
      "obj-167",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-166",
      0
     ],
     "destination": [
      "obj-167",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-167",
      0
     ],
     "destination": [
      "obj-169",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-169",
      0
     ],
     "destination": [
      "obj-168",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-167",
      1
     ],
     "destination": [
      "obj-170",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-170",
      0
     ],
     "destination": [
      "obj-168",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-167",
      2
     ],
     "destination": [
      "obj-171",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-171",
      0
     ],
     "destination": [
      "obj-168",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-167",
      3
     ],
     "destination": [
      "obj-172",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-172",
      0
     ],
     "destination": [
      "obj-168",
      3
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-168",
      0
     ],
     "destination": [
      "obj-173",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-173",
      0
     ],
     "destination": [
      "obj-174",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-176",
      0
     ],
     "destination": [
      "obj-177",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-179",
      0
     ],
     "destination": [
      "obj-180",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-181",
      0
     ],
     "destination": [
      "obj-182",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-182",
      0
     ],
     "destination": [
      "obj-183",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-184",
      0
     ],
     "destination": [
      "obj-185",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-185",
      0
     ],
     "destination": [
      "obj-186",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-187",
      0
     ],
     "destination": [
      "obj-188",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-188",
      0
     ],
     "destination": [
      "obj-189",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-190",
      0
     ],
     "destination": [
      "obj-191",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-191",
      1
     ],
     "destination": [
      "obj-192",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-192",
      0
     ],
     "destination": [
      "obj-193",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-191",
      0
     ],
     "destination": [
      "obj-194",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-194",
      0
     ],
     "destination": [
      "obj-195",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-196",
      0
     ],
     "destination": [
      "obj-197",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-197",
      0
     ],
     "destination": [
      "obj-198",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-198",
      0
     ],
     "destination": [
      "obj-199",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-200",
      0
     ],
     "destination": [
      "obj-191",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-201",
      0
     ],
     "destination": [
      "obj-197",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-193",
      0
     ],
     "destination": [
      "obj-202",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-199",
      0
     ],
     "destination": [
      "obj-202",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-202",
      0
     ],
     "destination": [
      "obj-203",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-203",
      0
     ],
     "destination": [
      "obj-204",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-206",
      0
     ],
     "destination": [
      "obj-207",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-207",
      0
     ],
     "destination": [
      "obj-208",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      0
     ],
     "destination": [
      "obj-209",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      1
     ],
     "destination": [
      "obj-210",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      2
     ],
     "destination": [
      "obj-211",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      3
     ],
     "destination": [
      "obj-212",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      4
     ],
     "destination": [
      "obj-213",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      5
     ],
     "destination": [
      "obj-214",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      6
     ],
     "destination": [
      "obj-215",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      7
     ],
     "destination": [
      "obj-216",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      8
     ],
     "destination": [
      "obj-217",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-217",
      0
     ],
     "destination": [
      "obj-218",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-217",
      1
     ],
     "destination": [
      "obj-219",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-219",
      0
     ],
     "destination": [
      "obj-220",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-208",
      9
     ],
     "destination": [
      "obj-221",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      0
     ],
     "destination": [
      "obj-222",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      1
     ],
     "destination": [
      "obj-223",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      2
     ],
     "destination": [
      "obj-224",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      3
     ],
     "destination": [
      "obj-225",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      4
     ],
     "destination": [
      "obj-226",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      5
     ],
     "destination": [
      "obj-227",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      6
     ],
     "destination": [
      "obj-228",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      7
     ],
     "destination": [
      "obj-229",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      8
     ],
     "destination": [
      "obj-230",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      9
     ],
     "destination": [
      "obj-231",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      10
     ],
     "destination": [
      "obj-232",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-221",
      11
     ],
     "destination": [
      "obj-233",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      0
     ],
     "destination": [
      "obj-234",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      1
     ],
     "destination": [
      "obj-235",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      2
     ],
     "destination": [
      "obj-236",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      3
     ],
     "destination": [
      "obj-237",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      4
     ],
     "destination": [
      "obj-238",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      5
     ],
     "destination": [
      "obj-239",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      6
     ],
     "destination": [
      "obj-240",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      7
     ],
     "destination": [
      "obj-241",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      8
     ],
     "destination": [
      "obj-242",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      9
     ],
     "destination": [
      "obj-243",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      10
     ],
     "destination": [
      "obj-244",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      11
     ],
     "destination": [
      "obj-245",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      12
     ],
     "destination": [
      "obj-246",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      13
     ],
     "destination": [
      "obj-247",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-233",
      14
     ],
     "destination": [
      "obj-248",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-251",
      0
     ],
     "destination": [
      "obj-252",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-252",
      0
     ],
     "destination": [
      "obj-253",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-255",
      0
     ],
     "destination": [
      "obj-256",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-256",
      0
     ],
     "destination": [
      "obj-257",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-259",
      0
     ],
     "destination": [
      "obj-260",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-260",
      0
     ],
     "destination": [
      "obj-261",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-263",
      0
     ],
     "destination": [
      "obj-264",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-264",
      0
     ],
     "destination": [
      "obj-265",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-267",
      0
     ],
     "destination": [
      "obj-268",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-268",
      0
     ],
     "destination": [
      "obj-269",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-271",
      0
     ],
     "destination": [
      "obj-272",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-272",
      0
     ],
     "destination": [
      "obj-273",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-275",
      0
     ],
     "destination": [
      "obj-276",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-276",
      0
     ],
     "destination": [
      "obj-277",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-279",
      0
     ],
     "destination": [
      "obj-280",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-280",
      0
     ],
     "destination": [
      "obj-281",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-283",
      0
     ],
     "destination": [
      "obj-284",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-284",
      0
     ],
     "destination": [
      "obj-285",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-287",
      0
     ],
     "destination": [
      "obj-288",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-288",
      0
     ],
     "destination": [
      "obj-289",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-291",
      0
     ],
     "destination": [
      "obj-292",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-292",
      0
     ],
     "destination": [
      "obj-293",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-295",
      0
     ],
     "destination": [
      "obj-296",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-296",
      0
     ],
     "destination": [
      "obj-297",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-299",
      0
     ],
     "destination": [
      "obj-300",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-300",
      0
     ],
     "destination": [
      "obj-301",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-303",
      0
     ],
     "destination": [
      "obj-304",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-304",
      0
     ],
     "destination": [
      "obj-305",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-307",
      0
     ],
     "destination": [
      "obj-308",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-308",
      0
     ],
     "destination": [
      "obj-309",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-311",
      0
     ],
     "destination": [
      "obj-312",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-312",
      0
     ],
     "destination": [
      "obj-313",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-315",
      0
     ],
     "destination": [
      "obj-316",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-316",
      0
     ],
     "destination": [
      "obj-317",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-319",
      0
     ],
     "destination": [
      "obj-320",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-320",
      0
     ],
     "destination": [
      "obj-321",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-323",
      0
     ],
     "destination": [
      "obj-324",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-324",
      0
     ],
     "destination": [
      "obj-325",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-327",
      0
     ],
     "destination": [
      "obj-328",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-328",
      0
     ],
     "destination": [
      "obj-329",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-331",
      0
     ],
     "destination": [
      "obj-332",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-332",
      0
     ],
     "destination": [
      "obj-333",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-335",
      0
     ],
     "destination": [
      "obj-336",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-336",
      0
     ],
     "destination": [
      "obj-337",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-339",
      0
     ],
     "destination": [
      "obj-340",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-340",
      0
     ],
     "destination": [
      "obj-341",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-342",
      0
     ],
     "destination": [
      "obj-343",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-343",
      0
     ],
     "destination": [
      "obj-344",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-345",
      0
     ],
     "destination": [
      "obj-346",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-346",
      0
     ],
     "destination": [
      "obj-347",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-349",
      0
     ],
     "destination": [
      "obj-350",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-350",
      0
     ],
     "destination": [
      "obj-348",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-351",
      0
     ],
     "destination": [
      "obj-352",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-352",
      0
     ],
     "destination": [
      "obj-348",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-353",
      0
     ],
     "destination": [
      "obj-354",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-354",
      0
     ],
     "destination": [
      "obj-355",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-355",
      0
     ],
     "destination": [
      "obj-356",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-357",
      0
     ],
     "destination": [
      "obj-358",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-358",
      0
     ],
     "destination": [
      "obj-359",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-359",
      0
     ],
     "destination": [
      "obj-360",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-361",
      0
     ],
     "destination": [
      "obj-362",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-362",
      0
     ],
     "destination": [
      "obj-363",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-364",
      0
     ],
     "destination": [
      "obj-365",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-365",
      0
     ],
     "destination": [
      "obj-366",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-367",
      0
     ],
     "destination": [
      "obj-368",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-368",
      0
     ],
     "destination": [
      "obj-369",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-370",
      0
     ],
     "destination": [
      "obj-371",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-371",
      0
     ],
     "destination": [
      "obj-372",
      0
     ]
    }
   }
  ]
 }
}