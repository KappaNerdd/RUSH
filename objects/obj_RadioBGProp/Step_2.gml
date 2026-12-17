var _camX = scr_GetCamPosX();
var _camY = scr_GetCamPosY();

x = startX + 1680;
y = startY + (_camY * scrollSpd) + 960 + 480;

image_xscale = startXScale + extraScale;
image_yscale = startYScale + extraScale;

array_set(obj_RadioManager.bgDetails, arrayCheck, scr_RadioAddBG(oName, startX, startY, scrollSpd, depth, startXScale, startYScale, image_alpha, antiA));