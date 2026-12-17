var _camX = scr_GetCamPosX();
var _camY = scr_GetCamPosY();

draw_sprite_ext(sprite_index, image_index, _camX + sprX, _camY + sprY, scale, scale, angle, c_white, 1);

if sprX >= 639.5 {
	draw_sprite_ext(spr_Pixel, image_index, _camX, _camY, 640, 480, 0, c_white, scale / 12);
}
