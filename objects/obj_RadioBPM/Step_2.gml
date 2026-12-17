var _camX = scr_GetCamPosX();
var _camY = scr_GetCamPosY();

x = startX + _camX;
y = startY + (_camY * scrollSpd) + 4000;

startYScale = 1;

if startX <= 640 {
	image_xscale = 1;
	startXScale = 1;
} else {
	image_xscale = -1;
	startXScale = -1;
}

scrollSpd = -1.5;

image_yscale = 1;

depth = -120;