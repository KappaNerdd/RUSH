var _camX = scr_GetCamPosX();
var _camY = scr_GetCamPosY();

draw_sprite_tiled_ext(sprite_index, image_index, _camX + bgX, _camY + bgY, 1, 1, c_grey, image_alpha);
