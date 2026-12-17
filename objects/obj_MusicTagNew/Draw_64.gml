display_set_gui_size(768, 432);

draw_sprite_ext(spr_MusTagBox, 0, moveX, 380, 13, 2.5, 0, c_white, 0.5);
draw_sprite_ext(spr_MusTagIcon, 0, moveX + 8, 380, 1, 1, 0, c_white, 1);
draw_sprite_ext(sprite_index, image_index, moveX + 380, 380, 1, 1, 0, c_white, 1);

draw_set_valign(fa_middle);
	draw_text_ext_transformed_color(moveX + 28, 380, "\"" + scr_LocalText(string(songName)) + "\" - " + scr_LocalText(string(songCredits)), 24, 300, 1, 1, 0, c_white, c_white, c_white, c_white, image_alpha);
draw_set_valign(fa_top);
