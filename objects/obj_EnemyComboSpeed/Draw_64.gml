display_set_gui_size(768, 432);

if scr_GetCamObjPosX(global.PlayerID.x) <= 230 && scr_GetCamObjPosY(global.PlayerID.y) >= 250 {
	image_alpha = lerp(image_alpha, 0.5, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

var _font = global.CounterFont;
	
if global.MIND {
	_font = scr_FontAnim(image_index);
}

if enemyCombo > 0 {
	draw_sprite_ext(sprite_index, image_index, comboX + newX[2] - 3, comboY + newY[2] - 28, sizeChange + 0.5, sizeChange + 0.5, sprAngle, c_black, image_alpha);
	draw_sprite_ext(sprite_index, image_index, comboX + newX[2], comboY + newY[2] - 30, sizeChange + 0.5, sizeChange + 0.5, sprAngle, c_white, image_alpha);
	
	draw_set_valign(fa_bottom);
		var _text = string_delete(scr_LocalText(comboNames[enemyIndex][2]), 1, 1);
		
		draw_text_transformed_color(comboX + newX[2] + 34, comboY + newY[2] - 26, _text, sizeChange, sizeChange, 0, c_black, c_black, c_black, c_black, image_alpha);
		draw_text_transformed_color(comboX + newX[2] + 37, comboY + newY[2] - 28, _text, sizeChange, sizeChange, 0, c_white, c_white, c_white, c_white, image_alpha);
	draw_set_font(_font);
		var _combo = scr_ConvertVars(enemyCombo, 2);
		var _comboWidth = string_width(_combo) * sizeChange;
		
		draw_text_transformed_color(comboX + newX[1] - 3, comboY + newY[1] + 2, _combo, sizeChange, sizeChange, 0, c_black, c_black, c_black, c_black, image_alpha);
		draw_text_transformed_color(comboX + newX[1], comboY + newY[1], _combo, sizeChange, sizeChange, 0, c_white, c_white, scr_AltRGB(), scr_AltRGB(), image_alpha);
	
		if !global.MIND {
			draw_set_font(global.CounterWhiteFont);
				draw_text_transformed_color(comboX + newX[1], comboY + newY[1], _combo, sizeChange, sizeChange, 0, c_white, c_white, c_white, c_white, image_alpha);
			draw_set_font(_font);
		}
	draw_set_valign(fa_top);	
	draw_set_font(global.font_main);
	
	draw_sprite_ext(hitSpr, image_index, comboX + newX[1] + _comboWidth + 1, comboY + newY[1] + 2, sizeChange, sizeChange, 0, c_black, image_alpha);
	draw_sprite_ext(hitSpr, image_index, comboX + newX[1] + _comboWidth + 4, comboY + newY[1], sizeChange, sizeChange, 0, c_white, image_alpha);
	
	draw_sprite_ext(spr_Pixel, 0, comboX + newY[0] - 3, comboY + newY[0] + 12, 56, 1.5, 0, c_black, image_alpha);
	draw_sprite_ext(spr_Pixel, 0, comboX + newY[0], comboY + newY[0] + 10, 56, 1.5, 0, merge_color(c_black, scr_AltRGB(), 0.5), image_alpha);
	draw_sprite_ext(spr_Pixel, 0, comboX + newY[0], comboY + newY[0] + 10, 56 * (enemyComboTimer / enemyComboFrames), 1.5, 0, scr_AltRGB("p2"), image_alpha);
}
