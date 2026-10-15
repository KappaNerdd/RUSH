display_set_gui_size(768, 432);

if scr_GetCamObjPosX(global.PlayerID.x) <= 225 && scr_GetCamObjPosY(global.PlayerID.y) >= 215 {
	image_alpha = lerp(image_alpha, 0.5, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

if sizeChange > 1 {
	sizeChange -= 0.01;
	
	if !global.SimplifyVFX {
		var _shake = power(4, 2) * 0.1 * enemyCombo / 4;
		
		newX = random_range(-_shake, _shake);
		newY = random_range(-_shake, _shake);
	
		newX2 = random_range(-_shake, _shake);
		newY2 = random_range(-_shake, _shake);
		
		newX3 = random_range(-_shake, _shake);
		newY3 = random_range(-_shake, _shake);
	}
} else {
	sizeChange = 1;
	
	newX = 0;
	newY = 0;
	
	newX2 = 0;
	newY2 = 0;
	
	newX3 = 0;
	newY3 = 0;
}

if enemyCombo > 0 {
	var _comboHits = spr_EnemyComboHITS;
	var _comboFont = global.EnemyComboFont;
	
	if global.MIND {
		_comboHits = spr_EnemyComboHITSHead;
		_comboFont = global.EnemyComboFontHead;
	}

	draw_set_font(_comboFont);
	draw_set_halign(fa_right);
		var _combo0 = "0";
	
		if enemyCombo >= 10 {
			_combo0 = "";
		}
		
		draw_text_transformed_color(comboX + newX2 + 40, comboY + newY2, _combo0 + string(enemyCombo), sizeChange, sizeChange, 0, c_white, c_white, scr_AltRGB(), scr_AltRGB(), image_alpha);
	draw_set_halign(fa_left);	
	draw_set_font(global.font_main);
	
	draw_sprite_ext(sprite_index, image_index, comboX + newX3, comboY + newY3 - 30, sizeChange, sizeChange, 0, c_white, image_alpha);
	draw_sprite_ext(_comboHits, image_index, comboX + newX + 80, comboY + newY, sizeChange, sizeChange, 0, c_white, image_alpha);
	draw_sprite_ext(spr_Pixel, 0, comboX + newY + 10, comboY + newX + 30, 75 * (enemyComboTimer / enemyComboFrames), 1.5, 0, scr_AltRGB("p2"), image_alpha);
}
