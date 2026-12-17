var _extraY = 45 * scrollMult;

if sprite_index == spr_MCursorConfirm or cursor_sprite == spr_MCursorConfirm {
	_extraY = 1 * scrollMult;
}

if !mouseControl {
	draw_self();
}

draw_text_transformed_color(x, y - _extraY, scr_LocalText(objName), image_xscale, image_yscale, 0, c_white, c_white, c_white, c_white, 1);

if obj_RadioManager.showCam {
	draw_sprite_ext(spr_Pixel, 0, camX, 960 + 640, camWidth / 2, camHeight / 2, 0, c_red, 0.25);
}
