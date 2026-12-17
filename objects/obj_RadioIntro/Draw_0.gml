var _camX = scr_GetCamPosX();
var _camY = scr_GetCamPosY();

draw_sprite_ext(sprite_index, image_index, _camX, _camY, 640, 480, 0, c_white, image_alpha);

image_alpha -= 0.005;

if image_alpha <= 0 {
	instance_destroy();
}