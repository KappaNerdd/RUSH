display_set_gui_size(854, 480);

var _font = global.CounterFont;
var _col = c_white;

if global.MIND {
	_font = scr_FontAnim();
	_col = scr_AltRGB();
}

if scr_GetCamObjPosX(global.PlayerID.x) <= 150 && scr_GetCamObjPosY(global.PlayerID.y) <= 105 {
	image_alpha = lerp(image_alpha, 0.5, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

draw_sprite_ext(sprite_index, image_index, eggmanX - 3, eggmanY - 3, 1, 1, 0, c_black, image_alpha);
draw_sprite_ext(sprite_index, image_index, eggmanX, eggmanY, 1, 1, 0, c_white, image_alpha);

draw_set_valign(fa_middle);
draw_set_font(_font);
	var _fullText = scr_ConvertVars(ceil(altEnemy), 3);
	
	draw_text_transformed_color(eggmanX + enemyX - 3, eggmanY + enemyY - 3, _fullText, 1, 1, textAngle, c_black, c_black, c_black, c_black, image_alpha);
	draw_text_transformed_color(eggmanX + enemyX, eggmanY + enemyY, _fullText, 1, 1, textAngle, c_white, c_white, scr_AltRGB(), scr_AltRGB(), image_alpha);
	
	if !global.MIND {
		draw_set_font(global.CounterWhiteFont);
			draw_text_transformed_color(eggmanX + enemyX, eggmanY + enemyY, _fullText, 1, 1, textAngle, c_white, c_white, c_white, c_white, image_alpha);
		draw_set_font(_font);
	}
draw_set_font(global.font_main);
draw_set_valign(fa_top);
draw_set_halign(fa_left);

//if scr_SLevelCheck().complete 
	draw_sprite_ext(tracker.ranks[rankCheck][global.MIND], rankFrames, eggmanX + rankX - 3, eggmanY + rankY - 3, rankScale, rankScale, textAngle, c_black, image_alpha);
	draw_sprite_ext(tracker.ranks[rankCheck][global.MIND], rankFrames, eggmanX + rankX, eggmanY + rankY, rankScale, rankScale, textAngle, c_white, image_alpha);
	