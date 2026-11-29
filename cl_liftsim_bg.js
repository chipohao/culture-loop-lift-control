// cl_liftsim_bg.js：吊件控制視窗「連本機模擬機台」按鈕用。和 cl_liftsim.js 一樣，但只在背景啟動模擬機台，不開瀏覽器。
process.env.CL_LIFTSIM_NO_BROWSER = "1";
require("./cl_liftsim.js");
