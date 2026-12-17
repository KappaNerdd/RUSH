var _camX = scr_GetCamPosX();
var _camY = scr_GetCamPosY();

if distance_to_point(_camX, _camY) < global.CamSafeArea {
	draw_self();
}