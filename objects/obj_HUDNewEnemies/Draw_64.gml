display_set_gui_size(854, 480);

var _lenX = lengthdir_x;
var _lenY = lengthdir_y;
var _lenDis = 20;
var _lenRank = 5.25;

var _font = global.CounterFont;
var _col = c_white;

if global.MIND {
	_font = scr_FontAnim(image_index);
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
	
	draw_text_transformed_color(eggmanX + _lenX(_lenDis, textAngle) - 3, eggmanY + _lenY(_lenDis, textAngle) - 3, _fullText, scaling, scaling, textAngle, c_black, c_black, c_black, c_black, image_alpha);
	draw_text_transformed_color(eggmanX + _lenX(_lenDis, textAngle), eggmanY + _lenY(_lenDis, textAngle), _fullText, scaling, scaling, textAngle, c_white, c_white, scr_AltRGB(), scr_AltRGB(), image_alpha);
	
	if !global.MIND {
		draw_set_font(global.CounterWhiteFont);
			draw_text_transformed_color(eggmanX + _lenX(_lenDis, textAngle), eggmanY + _lenY(_lenDis, textAngle), _fullText, scaling, scaling, textAngle, c_white, c_white, c_white, c_white, image_alpha);
		draw_set_font(_font);
	}
draw_set_font(global.font_main);
draw_set_valign(fa_top);
draw_set_halign(fa_left);

if scr_SLevelCheck().complete {
	draw_sprite_ext(tracker.ranks[rankCheck][global.MIND], rankFrames, eggmanX + _lenX(_lenDis * _lenRank, textAngle) - 3, eggmanY + _lenY(_lenDis * _lenRank, textAngle) - 3, rankScale, rankScale, textAngle, c_black, image_alpha);
	draw_sprite_ext(tracker.ranks[rankCheck][global.MIND], rankFrames, eggmanX + _lenX(_lenDis * _lenRank, textAngle), eggmanY + _lenY(_lenDis * _lenRank, textAngle), rankScale, rankScale, textAngle, c_white, image_alpha);
}
