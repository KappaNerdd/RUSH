display_set_gui_size(768, 432);

var _font = global.CounterFont;

if global.MIND {
	_font = scr_FontAnim();
}

if scr_GetCamObjPosX(global.PlayerID.x) >= 330 && scr_GetCamObjPosX(global.PlayerID.x) <= 420 && scr_GetCamObjPosY(global.PlayerID.y) <= 75 {
	altAlpha = lerp(altAlpha, 0.5, 0.5);
} else {
	altAlpha = lerp(altAlpha, 1, 0.25);
}

draw_set_halign(fa_center);
draw_set_font(_font);
	var _plus = "+";
	
	if fullScore < 0 {
		_plus = "";
	}
	
	if !global.DisableHUD {
		draw_text_transformed_color(sprX, sprY - 3, string(_plus) + string(fullScore), 0.75, sprYScale, 0, c_black, c_black, c_black, c_black, image_alpha * altAlpha);
		draw_text_transformed_color(sprX, sprY, string(_plus) + string(fullScore), 0.75, sprYScale, 0, c_white, c_white, scr_AltRGB(), scr_AltRGB(), image_alpha * altAlpha);
		
		if !global.MIND {
			draw_set_font(global.CounterWhiteFont);
				draw_text_transformed_color(sprX, sprY, string(_plus) + string(fullScore), 0.75, sprYScale, 0, c_white, c_white, c_white, c_white, image_alpha * altAlpha);
			draw_set_font(_font);
		}
	}
draw_set_halign(fa_left);
draw_set_font(global.font_main);
