var _camX = scr_GetCamPosX();
var _camY = scr_GetCamPosY();
var _col = c_white;

if global.MIND {
	_col = c_black;
}

draw_sprite_ext(sprite_index, image_index, _camX, _camY, image_xscale, image_yscale, 0, _col, 1);