startX = 768;
startY = 0;

editing = false;

clickedObj = noone;

depth = -12;

///-----Button-----///
var _baseY = 30;
var _w = 16;
var _h = 16;

//X-Pos
scr_CreateGUIButtons(50, _baseY, _w, _h, "<", noone, id, true, true, scr_RadioPosL);
scr_CreateGUIButtons(100, _baseY, _w, _h, ">", noone, id, true, true, scr_RadioPosR);

//Y-Pos
scr_CreateGUIButtons(50, _baseY + 30, _w, _h, "<", noone, id, true, true, scr_RadioPosU);
scr_CreateGUIButtons(100, _baseY + 30, _w, _h, ">", noone, id, true, true, scr_RadioPosD);

//Z-Pos/Depth
scr_CreateGUIButtons(50, _baseY + 60, _w, _h, "<", noone, id, true, true, scr_RadioDepthLow);
scr_CreateGUIButtons(100, _baseY + 60, _w, _h, ">", noone, id, true, true, scr_RadioDepthHigh);

//X-Scale
scr_CreateGUIButtons(50, _baseY + 90, _w, _h, "<", noone, id, true, true, scr_RadioScaleXLow);
scr_CreateGUIButtons(100, _baseY + 90, _w, _h, ">", noone, id, true, true, scr_RadioScaleXHigh);

//Y-Scale
scr_CreateGUIButtons(50, _baseY + 120, _w, _h, "<", noone, id, true, true, scr_RadioScaleYLow);
scr_CreateGUIButtons(100, _baseY + 120, _w, _h, ">", noone, id, true, true, scr_RadioScaleYHigh);

//Scroll Speed
scr_CreateGUIButtons(50, _baseY + 150, _w, _h, "<", noone, id, true, true, scr_RadioScrollLow);
scr_CreateGUIButtons(100, _baseY + 150, _w, _h, ">", noone, id, true, true, scr_RadioScrollHigh);

//Image Alpha
scr_CreateGUIButtons(50, _baseY + 180, _w, _h, "<", noone, id, true, true, scr_RadioAlphaLow);
scr_CreateGUIButtons(100, _baseY + 180, _w, _h, ">", noone, id, true, true, scr_RadioAlphaHigh);

//Show Edit Background
scr_CreateGUIButtons(30, 250, _w * 6, _h, "rad_BG", "Bruh", id, false, false, scr_RadioEditBG);

//Play Intro
scr_CreateGUIButtons(30, 250 + 30, _w * 6, _h, "rad_Intro", "Moment", id, false, false, scr_RadioPlayIntro);

//Show Camera
scr_CreateGUIButtons(30, 250 + 60, _w * 6, _h, "rad_ShowCam", "FUCK", id, false, false, scr_RadioShowCam);

//Reset Camera
scr_CreateGUIButtons(30, 250 + 90, _w * 6, _h, "rad_ResetCam", "ME, MAN", id, false, false, scr_RadioResetCam);

//Save
scr_CreateGUIButtons(30, 250 + 120, _w * 6, _h, "fs_Save", "GOKU", id, false, false, scr_SaveRadioCustom);

//Leave Edit Mode
scr_CreateGUIButtons(30, 250 + 150, _w * 6, _h, "rad_LeaveEdit", "RULES", id, false, false, scr_RadioLeaveEdit);
