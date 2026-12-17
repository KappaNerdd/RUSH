display_set_gui_size(768, 432);

if scr_GetCamObjPosX(global.PlayerID.x) >= 700 && scr_GetCamObjPosY(global.PlayerID.y) >= 400 {
	image_alpha = lerp(image_alpha, 0.5, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

draw_set_halign(fa_right);
draw_set_valign(fa_middle);
	draw_text_ext_transformed_color(powerX - 19, powerY + 3, scr_LocalText(powerText), -1, 100, 1, 1, 0, c_black, c_black, c_black, c_black, image_alpha);
	draw_text_ext_transformed_color(powerX - 22, powerY, scr_LocalText(powerText), -1, 100, 1, 1, 0, c_white, c_white, c_white, c_white, image_alpha);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

draw_sprite_ext(sprite_index, image_index, powerX + 3, powerY + 3, 1, 1, 0, c_black, image_alpha);
draw_sprite_ext(sprite_index, image_index, powerX, powerY, 1, 1, 0, c_white, image_alpha);

if global.MIND {
	draw_sprite_ext(spr_PowerOutlineHead, image_index, powerX, powerY, 1, 1, 0, c_white, image_alpha);
}