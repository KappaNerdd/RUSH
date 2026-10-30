display_set_gui_size(768, 432);

draw_set_halign(fa_right);
	draw_text_transformed_color(powerX + 14, powerY - 27, scr_LocalText(powerText), 1, 1, 0, c_black, c_black, c_black, c_black, image_alpha);
	draw_text_transformed_color(powerX + 11, powerY - 30, scr_LocalText(powerText), 1, 1, 0, c_white, c_white, c_white, c_white, image_alpha);
draw_set_halign(fa_left);

draw_sprite_ext(sprite_index, image_index, powerX + 3, powerY + 3, 1, 1, 0, c_black, image_alpha);
draw_sprite_ext(sprite_index, image_index, powerX, powerY, 1, 1, 0, c_white, image_alpha);
