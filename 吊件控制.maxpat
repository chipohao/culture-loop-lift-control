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
   60,
   60,
   1000,
   670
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
      760,
      1440,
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
      6,
      52,
      488,
      214
     ],
     "id": "obj-265"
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
      1440,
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
      12,
      78,
      476,
      78
     ],
     "id": "obj-266"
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
      1440,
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
      12,
      160,
      476,
      70
     ],
     "id": "obj-267"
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
      1440,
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
      6,
      272,
      488,
      124
     ],
     "id": "obj-268"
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
      1440,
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
      6,
      402,
      488,
      140
     ],
     "id": "obj-269"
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
      1440,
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
      6,
      548,
      488,
      112
     ],
     "id": "obj-270"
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
      1440,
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
      500,
      52,
      494,
      608
     ],
     "id": "obj-271"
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
     "text": "① 面板參數：預設值 → 數字 → 加上名稱 → s lift_in。node 啟動後會送 ready，r lift_resend 讓每個數字再送一次（node 還沒啟動時送的會被丟掉）",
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
     "text": "目標深度 mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      70,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      432,
      85,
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
     "text": "loadmess 500",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      94,
      84,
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
      120,
      94,
      90,
      22
     ],
     "id": "obj-5"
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
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      99,
      430,
      65,
      22
     ],
     "minimum": 5,
     "maximum": 3000,
     "id": "obj-6"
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
      154,
      96,
      22
     ],
     "id": "obj-7"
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
      184,
      65,
      22
     ],
     "id": "obj-8"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "rpm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      220,
      70,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      462,
      35,
      20
     ],
     "id": "obj-9",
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
     "text": "loadmess 300",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      94,
      84,
      22
     ],
     "id": "obj-10"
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
      320,
      94,
      90,
      22
     ],
     "id": "obj-11"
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
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      49,
      460,
      60,
      22
     ],
     "minimum": 0,
     "id": "obj-12"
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
      220,
      154,
      77,
      22
     ],
     "id": "obj-13"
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
      220,
      184,
      65,
      22
     ],
     "id": "obj-14"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "acc",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420,
      70,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      119,
      462,
      35,
      20
     ],
     "id": "obj-15",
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
     "text": "loadmess 200",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      94,
      84,
      22
     ],
     "id": "obj-16"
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
      520,
      94,
      90,
      22
     ],
     "id": "obj-17"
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
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      154,
      460,
      60,
      22
     ],
     "minimum": 0,
     "id": "obj-18"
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
      420,
      154,
      77,
      22
     ],
     "id": "obj-19"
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
      420,
      184,
      65,
      22
     ],
     "id": "obj-20"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "間隔 秒",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      620,
      70,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      266,
      90,
      20
     ],
     "id": "obj-21",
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
     "text": "loadmess 180",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      94,
      84,
      22
     ],
     "id": "obj-22"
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
      720,
      94,
      90,
      22
     ],
     "id": "obj-23"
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
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      602,
      264,
      60,
      22
     ],
     "minimum": 5,
     "id": "obj-24"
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
      620,
      154,
      109,
      22
     ],
     "id": "obj-25"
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
      620,
      184,
      65,
      22
     ],
     "id": "obj-26"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "每段停 秒",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      820,
      70,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      350,
      90,
      20
     ],
     "id": "obj-27",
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
     "text": "loadmess 10",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      94,
      77,
      22
     ],
     "id": "obj-28"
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
      920,
      94,
      90,
      22
     ],
     "id": "obj-29"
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
      820,
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      602,
      348,
      60,
      22
     ],
     "minimum": 0,
     "id": "obj-30"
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
      820,
      154,
      109,
      22
     ],
     "id": "obj-31"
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
      820,
      184,
      65,
      22
     ],
     "id": "obj-32"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1420,
      70,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      667,
      350,
      20,
      20
     ],
     "id": "obj-33",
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
     "text": "loadmess 30",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1420,
      94,
      77,
      22
     ],
     "id": "obj-34"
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
      1520,
      94,
      90,
      22
     ],
     "id": "obj-35"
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
      1420,
      124,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      687,
      348,
      60,
      22
     ],
     "minimum": 0,
     "id": "obj-36"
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
      1420,
      154,
      109,
      22
     ],
     "id": "obj-37"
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
      1420,
      184,
      65,
      22
     ],
     "id": "obj-38"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "假數據（目標高度）：左低右高",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1020,
      70,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      210,
      300,
      20
     ],
     "id": "obj-39",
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
     "text": "loadmess 0.5",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      94,
      84,
      22
     ],
     "id": "obj-40"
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
      1120,
      94,
      90,
      22
     ],
     "id": "obj-41"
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
      1120,
      124,
      90,
      22
     ],
     "id": "obj-42"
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
      1120,
      154,
      77,
      22
     ],
     "id": "obj-43"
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
      1020,
      184,
      180,
      22
     ],
     "floatoutput": 1,
     "size": 1.0,
     "orientation": 1,
     "presentation": 1,
     "presentation_rect": [
      512,
      232,
      380,
      22
     ],
     "id": "obj-44"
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
      1020,
      214,
      84,
      22
     ],
     "id": "obj-45"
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
      1020,
      244,
      65,
      22
     ],
     "id": "obj-46"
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
      1820,
      70,
      90,
      22
     ],
     "id": "obj-47"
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
      1820,
      100,
      77,
      22
     ],
     "id": "obj-48"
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
      1820,
      130,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      900,
      232,
      60,
      22
     ],
     "id": "obj-49"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "自動模式　開／關",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1220,
      70,
      198,
      22.0
     ],
     "fontsize": 18.0,
     "presentation": 1,
     "presentation_rect": [
      578,
      88,
      300,
      26
     ],
     "id": "obj-50",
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
     "text": "loadmess 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      94,
      71,
      22
     ],
     "id": "obj-51"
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
      1320,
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
      1320,
      154,
      77,
      22
     ],
     "id": "obj-53"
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
      184,
      24,
      24
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      512,
      84,
      56,
      56
     ],
     "id": "obj-54",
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
      1220,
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
      1220,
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
     "text": "假數據自動變化（關掉用滑桿）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1620,
      70,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      540,
      184,
      440,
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
     "text": "loadmess 1",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1620,
      94,
      71,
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
      1620,
      124,
      24,
      24
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      512,
      182,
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
      1620,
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
      1620,
      184,
      65,
      22
     ],
     "id": "obj-61"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "範圍 深度 mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      300,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      294,
      90,
      20
     ],
     "id": "obj-62",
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
     "text": "loadmess 100",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      324,
      84,
      22
     ],
     "id": "obj-63"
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
      120,
      324,
      90,
      22
     ],
     "id": "obj-64"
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
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      602,
      292,
      60,
      22
     ],
     "minimum": 5,
     "maximum": 3000,
     "id": "obj-65"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend bandmin",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      20,
      384,
      102,
      22
     ],
     "id": "obj-66"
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
      414,
      65,
      22
     ],
     "id": "obj-67"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      220,
      300,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      667,
      294,
      20,
      20
     ],
     "id": "obj-68",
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
     "text": "loadmess 1100",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      324,
      90,
      22
     ],
     "id": "obj-69"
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
      320,
      324,
      90,
      22
     ],
     "id": "obj-70"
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
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      687,
      292,
      60,
      22
     ],
     "minimum": 5,
     "maximum": 3000,
     "id": "obj-71"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend bandmax",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      384,
      102,
      22
     ],
     "id": "obj-72"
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
      220,
      414,
      65,
      22
     ],
     "id": "obj-73"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "步伐 mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420,
      300,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      322,
      90,
      20
     ],
     "id": "obj-74",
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
     "text": "loadmess 300",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      324,
      84,
      22
     ],
     "id": "obj-75"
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
      520,
      324,
      90,
      22
     ],
     "id": "obj-76"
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
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      602,
      320,
      60,
      22
     ],
     "minimum": 0,
     "id": "obj-77"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend stepmin",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      420,
      384,
      102,
      22
     ],
     "id": "obj-78"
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
      420,
      414,
      65,
      22
     ],
     "id": "obj-79"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      620,
      300,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      667,
      322,
      20,
      20
     ],
     "id": "obj-80",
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
     "text": "loadmess 900",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      324,
      84,
      22
     ],
     "id": "obj-81"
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
      720,
      324,
      90,
      22
     ],
     "id": "obj-82"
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
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      687,
      320,
      60,
      22
     ],
     "minimum": 0,
     "id": "obj-83"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "prepend stepmax",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      620,
      384,
      102,
      22
     ],
     "id": "obj-84"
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
      620,
      414,
      65,
      22
     ],
     "id": "obj-85"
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
      300,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      378,
      90,
      20
     ],
     "id": "obj-86",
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
     "text": "loadmess 2",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      324,
      71,
      22
     ],
     "id": "obj-87"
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
      920,
      324,
      90,
      22
     ],
     "id": "obj-88"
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
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      602,
      376,
      60,
      22
     ],
     "minimum": 0.1,
     "id": "obj-89"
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
      820,
      384,
      84,
      22
     ],
     "id": "obj-90"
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
      820,
      414,
      65,
      22
     ],
     "id": "obj-91"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1020,
      300,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      667,
      378,
      20,
      20
     ],
     "id": "obj-92",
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
     "text": "loadmess 10",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1020,
      324,
      77,
      22
     ],
     "id": "obj-93"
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
      1120,
      324,
      90,
      22
     ],
     "id": "obj-94"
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
      1020,
      354,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      687,
      376,
      60,
      22
     ],
     "minimum": 0.1,
     "id": "obj-95"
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
      1020,
      384,
      84,
      22
     ],
     "id": "obj-96"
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
      1020,
      414,
      65,
      22
     ],
     "id": "obj-97"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "k（每 1 rpm 幾 mm/s）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1220,
      300,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      606,
      150,
      20
     ],
     "id": "obj-98",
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
     "text": "loadmess 0",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1220,
      324,
      71,
      22
     ],
     "id": "obj-99"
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
      1320,
      324,
      90,
      22
     ],
     "id": "obj-100"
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
      1320,
      354,
      71,
      22
     ],
     "id": "obj-101"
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
      1320,
      384,
      77,
      22
     ],
     "id": "obj-102"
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
      1220,
      414,
      60,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      164,
      604,
      80,
      22
     ],
     "id": "obj-103"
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
      1220,
      444,
      65,
      22
     ],
     "id": "obj-104"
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
      1220,
      474,
      65,
      22
     ],
     "id": "obj-105"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "k、「自動模式」、假數據也會被 node 改：量到 k、按停止或故障、假數據換值時 node 用 set 更新面板",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1420,
      324,
      260,
      58.0
     ],
     "fontsize": 12,
     "id": "obj-106"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "② 按鈕：按下 → t b → 指令 → s lift_in。空白鍵也是停止",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      520,
      900,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-107"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "連 stomach.local",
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
      130,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      20,
      188,
      130,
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
     "id": "obj-108"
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
      579,
      27,
      22
     ],
     "id": "obj-109"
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
      609,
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
      20,
      639,
      65,
      22
     ],
     "id": "obj-111"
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
      348,
      188,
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
     "id": "obj-112"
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
     "id": "obj-113"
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
     "id": "obj-114"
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
     "id": "obj-115"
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
      480,
      545,
      130,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      172,
      430,
      60,
      24
     ],
     "id": "obj-116"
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
      480,
      579,
      27,
      22
     ],
     "id": "obj-117"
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
      480,
      609,
      40,
      22
     ],
     "id": "obj-118"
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
      480,
      639,
      65,
      22
     ],
     "id": "obj-119"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "+50 mm",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      630,
      545,
      130,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      240,
      430,
      70,
      24
     ],
     "id": "obj-120"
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
      630,
      579,
      27,
      22
     ],
     "id": "obj-121"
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
      630,
      609,
      72,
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
      630,
      639,
      65,
      22
     ],
     "id": "obj-123"
    }
   },
   {
    "box": {
     "maxclass": "textbutton",
     "text": "-50 mm",
     "numinlets": 1,
     "numoutlets": 3,
     "outlettype": [
      "",
      "",
      "int"
     ],
     "parameter_enable": 0,
     "patching_rect": [
      780,
      545,
      130,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      316,
      430,
      70,
      24
     ],
     "id": "obj-124"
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
      780,
      579,
      27,
      22
     ],
     "id": "obj-125"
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
      780,
      609,
      79,
      22
     ],
     "id": "obj-126"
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
      780,
      639,
      65,
      22
     ],
     "id": "obj-127"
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
      930,
      545,
      130,
      24
     ],
     "presentation": 1,
     "presentation_rect": [
      226,
      460,
      130,
      24
     ],
     "id": "obj-128"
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
      930,
      579,
      27,
      22
     ],
     "id": "obj-129"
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
      930,
      609,
      51,
      22
     ],
     "id": "obj-130"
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
      930,
      639,
      65,
      22
     ],
     "id": "obj-131"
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
      14,
      490,
      472,
      46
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
     "fontsize": 18.0,
     "fontface": 1,
     "id": "obj-132"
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
     "id": "obj-133"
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
     "id": "obj-134"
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
     "id": "obj-135"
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
     "id": "obj-136"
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
     "id": "obj-137"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "loadmess 192 168 1 100",
     "numinlets": 1,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1340,
      545,
      147,
      22
     ],
     "id": "obj-138"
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
     "id": "obj-139"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "pak 192 168 1 100",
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
     "id": "obj-140"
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
      160,
      189,
      42,
      22
     ],
     "id": "obj-141"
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
      206,
      189,
      42,
      22
     ],
     "id": "obj-142"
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
      252,
      189,
      42,
      22
     ],
     "id": "obj-143"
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
      298,
      189,
      42,
      22
     ],
     "id": "obj-144"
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
      1340,
      697,
      65,
      22
     ],
     "id": "obj-146"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "欄位名稱",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1560,
      545,
      120,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      634,
      60,
      20
     ],
     "id": "obj-147",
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
     "maxclass": "message",
     "text": "keys state pos_mm",
     "numinlets": 2,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1560,
      569,
      200,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      74,
      632,
      170,
      22
     ],
     "id": "obj-148"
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
      599,
      65,
      22
     ],
     "id": "obj-149"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "機台的欄位名稱不同時，改這格再點",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1560,
      629,
      220,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      250,
      634,
      236,
      20
     ],
     "id": "obj-150",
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
     "text": "r lift_patcher",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      1820,
      545,
      96,
      22
     ],
     "id": "obj-151"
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
      1820,
      575,
      77,
      22
     ],
     "id": "obj-152"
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
      1960,
      545,
      70,
      22
     ],
     "id": "obj-153"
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
      1960,
      575,
      40,
      22
     ],
     "id": "obj-154"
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
      1960,
      605,
      110,
      22
     ],
     "id": "obj-155"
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
      2080,
      545,
      70,
      22
     ],
     "id": "obj-156"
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
      2080,
      575,
      40,
      22
     ],
     "id": "obj-157"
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
      2080,
      605,
      110,
      22
     ],
     "id": "obj-158"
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
      2220,
      545,
      220,
      28
     ],
     "presentation": 1,
     "presentation_rect": [
      20,
      104,
      220,
      28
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
     "id": "obj-159"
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
      2450,
      583,
      40,
      22
     ],
     "id": "obj-160"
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
      2530,
      613,
      100,
      22
     ],
     "id": "obj-161"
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
      2530,
      643,
      392,
      22
     ],
     "id": "obj-162"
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
      2450,
      613,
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
      2450,
      643,
      65,
      22
     ],
     "id": "obj-164"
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
      2940,
      545,
      120,
      28
     ],
     "presentation": 1,
     "presentation_rect": [
      250,
      104,
      120,
      28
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
     "id": "obj-165"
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
      3070,
      583,
      27,
      22
     ],
     "id": "obj-166"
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
      3070,
      613,
      100,
      22
     ],
     "id": "obj-167"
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
      3070,
      643,
      373,
      22
     ],
     "id": "obj-168"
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
      2450,
      545,
      84,
      22
     ],
     "id": "obj-169"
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
      3070,
      545,
      71,
      22
     ],
     "id": "obj-170"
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
      2220,
      679,
      84,
      22
     ],
     "id": "obj-171"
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
      2220,
      709,
      77,
      22
     ],
     "id": "obj-172"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "（正式運作不用按這區；到穀米接真機用下面橘色 B 區）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      2220,
      739,
      460,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      20,
      136,
      466,
      20
     ],
     "id": "obj-173",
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
     "text": "③ node.script：cl_lift.js 負責連線、心跳、輪詢、節流、量速度、自動模式（含假數據）、寫紀錄檔。回報經 route 送到 lift_d_*",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      780,
      1100,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-174"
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
     "id": "obj-175"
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
     "id": "obj-176"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route connected state pos speed err raw note ready",
     "numinlets": 2,
     "numoutlets": 9,
     "outlettype": [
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
      1132,
      22
     ],
     "id": "obj-177"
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
     "id": "obj-178"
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
     "id": "obj-179"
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
     "id": "obj-180"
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
     "id": "obj-181"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "s lift_d_err",
     "numinlets": 1,
     "numoutlets": 0,
     "outlettype": [],
     "patching_rect": [
      580,
      905,
      130,
      22
     ],
     "id": "obj-182"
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
      720,
      905,
      130,
      22
     ],
     "id": "obj-183"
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
      860,
      905,
      130,
      22
     ],
     "id": "obj-184"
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
      1000,
      905,
      27,
      22
     ],
     "id": "obj-185"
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
      1000,
      935,
      90,
      22
     ],
     "id": "obj-186"
    }
   },
   {
    "box": {
     "maxclass": "newobj",
     "text": "route move auto_target sent logfile countdown k auto data host",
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
      1140,
      945,
      1272,
      22
     ],
     "id": "obj-187"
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
      1140,
      985,
      130,
      22
     ],
     "id": "obj-188"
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
      1280,
      985,
      134,
      22
     ],
     "id": "obj-189"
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
      1420,
      985,
      130,
      22
     ],
     "id": "obj-190"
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
      1560,
      985,
      130,
      22
     ],
     "id": "obj-191"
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
      1700,
      985,
      130,
      22
     ],
     "id": "obj-192"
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
      1840,
      985,
      130,
      22
     ],
     "id": "obj-193"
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
      1980,
      985,
      130,
      22
     ],
     "id": "obj-194"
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
      2120,
      985,
      130,
      22
     ],
     "id": "obj-195"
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
      2260,
      985,
      130,
      22
     ],
     "id": "obj-196"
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
      2400,
      1025,
      109,
      22
     ],
     "id": "obj-197"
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
      1050,
      600,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-198"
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
      1075,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      336,
      240,
      48,
      20
     ],
     "id": "obj-199",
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
      1099,
      121,
      22
     ],
     "id": "obj-200"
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
      1129,
      77,
      22
     ],
     "id": "obj-201"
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
      1159,
      24,
      24
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      386,
      238,
      24,
      24
     ],
     "id": "obj-202",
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
     "text": "狀態",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      220,
      1075,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      278,
      40,
      20
     ],
     "id": "obj-203",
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
      220,
      1099,
      96,
      22
     ],
     "id": "obj-204"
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
      1129,
      77,
      22
     ],
     "id": "obj-205"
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
      1159,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      54,
      276,
      110,
      22
     ],
     "id": "obj-206"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "深度 mm",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420,
      1075,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      174,
      278,
      60,
      20
     ],
     "id": "obj-207",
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
      420,
      1099,
      84,
      22
     ],
     "id": "obj-208"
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
      1129,
      77,
      22
     ],
     "id": "obj-209"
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
      1159,
      70,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      234,
      276,
      70,
      22
     ],
     "id": "obj-210"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "速度 mm/s",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      620,
      1075,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      314,
      278,
      70,
      20
     ],
     "id": "obj-211",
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
      620,
      1099,
      96,
      22
     ],
     "id": "obj-212"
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
      1129,
      77,
      22
     ],
     "id": "obj-213"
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
      1159,
      70,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      384,
      276,
      70,
      22
     ],
     "id": "obj-214"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "錯誤／故障",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      820,
      1075,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      306,
      75,
      20
     ],
     "id": "obj-215",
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
     "text": "r lift_d_err",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      820,
      1099,
      84,
      22
     ],
     "id": "obj-216"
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
      1129,
      77,
      22
     ],
     "id": "obj-217"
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
      1159,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      90,
      304,
      394,
      22
     ],
     "id": "obj-218"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "最近回應",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1020,
      1075,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      334,
      70,
      20
     ],
     "id": "obj-219",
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
      1020,
      1099,
      84,
      22
     ],
     "id": "obj-220"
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
      1129,
      77,
      22
     ],
     "id": "obj-221"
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
      1159,
      180,
      36
     ],
     "presentation": 1,
     "presentation_rect": [
      84,
      332,
      400,
      36
     ],
     "id": "obj-222"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "訊息",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1220,
      1075,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      372,
      40,
      20
     ],
     "id": "obj-223",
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
      1220,
      1099,
      90,
      22
     ],
     "id": "obj-224"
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
      1129,
      77,
      22
     ],
     "id": "obj-225"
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
      1159,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      54,
      370,
      430,
      22
     ],
     "id": "obj-226"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "上一段",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1235,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      578,
      50,
      20
     ],
     "id": "obj-227",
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
      20,
      1259,
      90,
      22
     ],
     "id": "obj-228"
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
      1289,
      77,
      22
     ],
     "id": "obj-229"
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
      1319,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      64,
      576,
      420,
      22
     ],
     "id": "obj-230"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "下一個目標",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      220,
      1235,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      152,
      80,
      20
     ],
     "id": "obj-231",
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
     "text": "r lift_d_countdown",
     "numinlets": 0,
     "numoutlets": 1,
     "outlettype": [
      ""
     ],
     "patching_rect": [
      220,
      1259,
      121,
      22
     ],
     "id": "obj-232"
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
      1289,
      77,
      22
     ],
     "id": "obj-233"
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
      1319,
      70,
      22
     ],
     "parameter_enable": 0,
     "presentation": 1,
     "presentation_rect": [
      592,
      150,
      55,
      22
     ],
     "id": "obj-234"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "這次目標",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      420,
      1235,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      412,
      70,
      20
     ],
     "id": "obj-235",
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
      420,
      1259,
      134,
      22
     ],
     "id": "obj-236"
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
      1289,
      77,
      22
     ],
     "id": "obj-237"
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
      1319,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      582,
      410,
      400,
      22
     ],
     "id": "obj-238"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "送出指令",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      620,
      1235,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      440,
      70,
      20
     ],
     "id": "obj-239",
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
      620,
      1259,
      90,
      22
     ],
     "id": "obj-240"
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
      1289,
      77,
      22
     ],
     "id": "obj-241"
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
      1319,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      582,
      438,
      400,
      22
     ],
     "id": "obj-242"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "紀錄檔",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      820,
      1235,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      468,
      70,
      20
     ],
     "id": "obj-243",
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
      820,
      1259,
      109,
      22
     ],
     "id": "obj-244"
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
      1289,
      77,
      22
     ],
     "id": "obj-245"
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
      1319,
      180,
      36
     ],
     "presentation": 1,
     "presentation_rect": [
      582,
      466,
      400,
      36
     ],
     "id": "obj-246"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "現在連到",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      1020,
      1235,
      198,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      240,
      60,
      20
     ],
     "id": "obj-247",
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
      1020,
      1259,
      90,
      22
     ],
     "id": "obj-248"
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
      1289,
      77,
      22
     ],
     "id": "obj-249"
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
      1319,
      180,
      22
     ],
     "presentation": 1,
     "presentation_rect": [
      76,
      238,
      250,
      24
     ],
     "id": "obj-250",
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
     "text": "⑤ 只在面板出現的標題、說明與底色區塊（panel，墊在最下層）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1415,
      600,
      22.0
     ],
     "fontsize": 12,
     "fontface": 1,
     "id": "obj-251"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "Culture Loop 吊件控制（穀米機台）　v1.12（2026-11-29）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1440,
      700,
      28.0
     ],
     "fontsize": 16,
     "presentation": 1,
     "presentation_rect": [
      10,
      8,
      700,
      24
     ],
     "textcolor": [
      0.95,
      0.95,
      0.95,
      1.0
     ],
     "fontface": 1,
     "id": "obj-252"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "空白鍵＝停止。軟體停不了，就直接切斷 24 V 電源。",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1474.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      10,
      32,
      700,
      20
     ],
     "textcolor": [
      1.0,
      0.8,
      0.75,
      1.0
     ],
     "id": "obj-253"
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
      1502.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      56,
      300,
      20
     ],
     "fontface": 1,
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
     "maxclass": "comment",
     "text": "A　沒有機台時測試用：連到這台電腦裡的模擬機台",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1530.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      20,
      82,
      460,
      20
     ],
     "textcolor": [
      0.1,
      0.4,
      0.18,
      1.0
     ],
     "fontface": 1,
     "id": "obj-255"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "B　指定 IP：真的機台（筆電先連上 Okome-2.4G）",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1558.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      20,
      164,
      460,
      20
     ],
     "textcolor": [
      0.6,
      0.28,
      0.02,
      1.0
     ],
     "fontface": 1,
     "id": "obj-256"
    }
   },
   {
    "box": {
     "maxclass": "comment",
     "text": "② 手動",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1586.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      406,
      200,
      20
     ],
     "fontface": 1,
     "id": "obj-257",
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
      1614.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      14,
      552,
      460,
      20
     ],
     "fontface": 1,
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
     "maxclass": "comment",
     "text": "④ 自動模式：用假數據模擬正式運作",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1642.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      510,
      56,
      470,
      20
     ],
     "fontface": 1,
     "id": "obj-259",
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
     "text": "勾起來（出現 X）就開始，每「間隔」秒一個新目標",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1670.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      578,
      116,
      400,
      20
     ],
     "id": "obj-260",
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
     "text": "秒後",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1698.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      652,
      152,
      40,
      20
     ],
     "id": "obj-261",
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
     "text": "深度往下為正，0 是開機時的位置",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1726.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      755,
      294,
      230,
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
     "maxclass": "comment",
     "text": "可以手動改",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1754.0,
      700,
      22.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      250,
      606,
      80,
      20
     ],
     "id": "obj-263",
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
     "text": "吊件幾乎一直在動：速度依距離算，走到下一個目標前只停「每段停」那麼久。\n要先有 k（③ 量速度，或手動填；用本機模擬時先用 0.5）。\n假數據只用來測試。",
     "numinlets": 1,
     "numoutlets": 0,
     "patching_rect": [
      20,
      1782.0,
      700,
      58.0
     ],
     "fontsize": 12,
     "presentation": 1,
     "presentation_rect": [
      512,
      512,
      470,
      60
     ],
     "id": "obj-264",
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
      "obj-4",
      0
     ],
     "destination": [
      "obj-6",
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
      "obj-6",
      0
     ]
    }
   },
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
      0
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
      "obj-10",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-11",
      0
     ],
     "destination": [
      "obj-12",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-12",
      0
     ],
     "destination": [
      "obj-13",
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
      "obj-14",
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
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-17",
      0
     ],
     "destination": [
      "obj-18",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-18",
      0
     ],
     "destination": [
      "obj-19",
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
      "obj-20",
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
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-23",
      0
     ],
     "destination": [
      "obj-24",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-24",
      0
     ],
     "destination": [
      "obj-25",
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
      "obj-26",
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
      "obj-30",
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
      "obj-30",
      0
     ],
     "destination": [
      "obj-31",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-31",
      0
     ],
     "destination": [
      "obj-32",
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
      "obj-36",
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
      "obj-36",
      0
     ],
     "destination": [
      "obj-37",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-37",
      0
     ],
     "destination": [
      "obj-38",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-42",
      0
     ],
     "destination": [
      "obj-43",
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
      "obj-44",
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
      "obj-44",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-43",
      0
     ],
     "destination": [
      "obj-44",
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
      "obj-45",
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
      "obj-48",
      0
     ],
     "destination": [
      "obj-49",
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
      "obj-63",
      0
     ],
     "destination": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-64",
      0
     ],
     "destination": [
      "obj-65",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-65",
      0
     ],
     "destination": [
      "obj-66",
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
      "obj-67",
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
      "obj-71",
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
      "obj-72",
      0
     ],
     "destination": [
      "obj-73",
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
      "obj-77",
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
      "obj-81",
      0
     ],
     "destination": [
      "obj-83",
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
      "obj-83",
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
      "obj-87",
      0
     ],
     "destination": [
      "obj-89",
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
      "obj-89",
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
      "obj-93",
      0
     ],
     "destination": [
      "obj-95",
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
      "obj-95",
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
      "obj-99",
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
      "obj-100",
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
      "obj-104",
      0
     ],
     "destination": [
      "obj-105",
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
      "obj-112",
      0
     ],
     "destination": [
      "obj-113",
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
      "obj-114",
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
      "obj-117",
      0
     ],
     "destination": [
      "obj-118",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-118",
      0
     ],
     "destination": [
      "obj-119",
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
      "obj-124",
      0
     ],
     "destination": [
      "obj-125",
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
      "obj-128",
      0
     ],
     "destination": [
      "obj-129",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-129",
      0
     ],
     "destination": [
      "obj-130",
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
      "obj-132",
      0
     ],
     "destination": [
      "obj-135",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-133",
      0
     ],
     "destination": [
      "obj-134",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-134",
      0
     ],
     "destination": [
      "obj-135",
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
      "obj-138",
      0
     ],
     "destination": [
      "obj-139",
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
      "obj-140",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-139",
      1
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
      "obj-142",
      0
     ],
     "destination": [
      "obj-140",
      1
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-139",
      2
     ],
     "destination": [
      "obj-143",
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
      "obj-140",
      2
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-139",
      3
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
      "obj-140",
      3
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
      "obj-154",
      0
     ],
     "destination": [
      "obj-155",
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
      "obj-160",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-160",
      1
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
      "obj-160",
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
      "obj-166",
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
      "obj-168",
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
      "obj-160",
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
      "obj-166",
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
      "obj-171",
      0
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
      "obj-173",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-175",
      0
     ],
     "destination": [
      "obj-176",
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
      "obj-177",
      0
     ],
     "destination": [
      "obj-178",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-177",
      1
     ],
     "destination": [
      "obj-179",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-177",
      2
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
      "obj-177",
      3
     ],
     "destination": [
      "obj-181",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-177",
      4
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
      "obj-177",
      5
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
      "obj-177",
      6
     ],
     "destination": [
      "obj-184",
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
      "obj-177",
      7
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
      "obj-177",
      8
     ],
     "destination": [
      "obj-187",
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
      "obj-187",
      1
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
      "obj-187",
      2
     ],
     "destination": [
      "obj-190",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-187",
      3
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
      "obj-187",
      4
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
      "obj-187",
      5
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
      "obj-187",
      6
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
      "obj-187",
      7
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
      "obj-187",
      8
     ],
     "destination": [
      "obj-196",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-187",
      9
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
      "obj-200",
      0
     ],
     "destination": [
      "obj-201",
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
      "obj-202",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-204",
      0
     ],
     "destination": [
      "obj-205",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-205",
      0
     ],
     "destination": [
      "obj-206",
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
      "obj-209",
      0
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
      "obj-212",
      0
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
      "obj-213",
      0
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
      "obj-216",
      0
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
      "obj-220",
      0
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
      "obj-224",
      0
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
      "obj-225",
      0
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
      "obj-228",
      0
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
      "obj-229",
      0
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
      "obj-232",
      0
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
      "obj-236",
      0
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
      "obj-237",
      0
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
      "obj-240",
      0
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
      "obj-241",
      0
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
      "obj-244",
      0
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
      "obj-245",
      0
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
      "obj-248",
      0
     ],
     "destination": [
      "obj-249",
      0
     ]
    }
   },
   {
    "patchline": {
     "source": [
      "obj-249",
      0
     ],
     "destination": [
      "obj-250",
      0
     ]
    }
   }
  ]
 }
}