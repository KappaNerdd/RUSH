display_set_gui_size(854, 480);

var _font = global.CounterFont;
var _col = c_white;

if global.MIND {
	_font = scr_FontAnim();
	_col = scr_AltRGB();
}

if scr_GetCamObjPosX(global.PlayerID.x) >= 575 && scr_GetCamObjPosY(global.PlayerID.y) <= 50 {
	image_alpha = lerp(image_alpha, 0.5, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

draw_sprite_ext(sprite_index, image_index, clockX + 3, clockY - 3, 1, 1, 0, c_black, image_alpha);
draw_sprite_ext(sprite_index, image_index, clockX, clockY, 1, 1, 0, c_white, image_alpha);

//draw_sprite_ext(_arrow, image_index, clockX + timeX, clockY + timeY - 8, -1, 0.5, 0, scr_AltRGB(), image_alpha);

draw_set_halign(fa_right);
draw_set_valign(fa_middle);
draw_set_font(_font);
	var _min = scr_ConvertMinutes(global.GameTime);
	var _sec = scr_ConvertSeconds(global.GameTime);
	var _centSec = scr_ConvertMilliseconds(global.GameTime);
	var _fullText = scr_ConvertTime(_min, _sec, _centSec);
	
	draw_text_transformed_color(clockX + timeX + 3, clockY + timeY - 3, _fullText, 1, 1, textAngle, c_black, c_black, c_black, c_black, image_alpha);
	draw_text_transformed_color(clockX + timeX, clockY + timeY, _fullText, 1, 1, textAngle, c_white, c_white, scr_AltRGB(), scr_AltRGB(), image_alpha);
	
	if !global.MIND {
		draw_set_font(global.CounterWhiteFont);
			draw_text_transformed_color(clockX + timeX, clockY + timeY, _fullText, 1, 1, textAngle, c_white, c_white, c_white, c_white, image_alpha);
		draw_set_font(_font);
	}
draw_set_font(global.font_main);
draw_set_valign(fa_top);
draw_set_halign(fa_left);

//if scr_SLevelCheck().complete {
	draw_sprite_ext(tracker.ranks[rankCheck][global.MIND], rankFrames, clockX + rankX + 3, clockY + rankY - 3, rankScale, rankScale, textAngle, c_black, image_alpha);
	draw_sprite_ext(tracker.ranks[rankCheck][global.MIND], rankFrames, clockX + rankX, clockY + rankY, rankScale, rankScale, textAngle, c_white, image_alpha);
//}
