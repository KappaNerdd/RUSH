display_set_gui_size(854, 480);

var _lenX = lengthdir_x;
var _lenY = lengthdir_y;
var _lenDis = 20;
var _lenRank = 6.75;

var _font = global.CounterFont;
var _col = merge_color(c_white, redTimeCol, redTime)

if global.MIND {
	_font = scr_FontAnim(image_index);
}

if scr_GetCamObjPosX(global.PlayerID.x) <= 150 && scr_GetCamObjPosY(global.PlayerID.y) <= 70 {
	image_alpha = lerp(image_alpha, 0.5, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

draw_sprite_ext(sprite_index, image_index, ringsX - 3, ringsY - 3, 1, 1, 0, c_black, image_alpha);
draw_sprite_ext(sprite_index, image_index, ringsX, ringsY, 1, 1, 0, _col, image_alpha);

draw_set_valign(fa_middle);
draw_set_font(_font);
	var _fullText = scr_ConvertVars(ceil(altRings), 4);
	
	draw_text_transformed_color(ringsX + _lenX(_lenDis, textAngle) - 3, ringsY + _lenY(_lenDis, textAngle) - 3, _fullText, scaling, scaling, textAngle, c_black, c_black, c_black, c_black, image_alpha);
	draw_text_transformed_color(ringsX + _lenX(_lenDis, textAngle), ringsY + _lenY(_lenDis, textAngle), _fullText, scaling, scaling, textAngle, redTimeCol, redTimeCol, scr_AltRGB(), scr_AltRGB(), image_alpha);
	
	if !global.MIND {
		draw_set_font(global.CounterWhiteFont);
			draw_text_transformed_color(ringsX + _lenX(_lenDis, textAngle), ringsY + _lenY(_lenDis, textAngle), _fullText, scaling, scaling, textAngle, redTimeCol, redTimeCol, redTimeCol, redTimeCol, image_alpha);
		draw_set_font(_font);
	}
draw_set_font(global.font_main);
draw_set_valign(fa_top);
draw_set_halign(fa_left);

if scr_SLevelCheck().complete {
	draw_sprite_ext(tracker.ranks[rankCheck][global.MIND], rankFrames, ringsX + _lenX(_lenDis * _lenRank, textAngle) - 3, ringsY + _lenY(_lenDis * _lenRank, textAngle) - 3, rankScale, rankScale, textAngle, c_black, image_alpha);
	draw_sprite_ext(tracker.ranks[rankCheck][global.MIND], rankFrames, ringsX + _lenX(_lenDis * _lenRank, textAngle), ringsY + _lenY(_lenDis * _lenRank, textAngle), rankScale, rankScale, textAngle, c_white, image_alpha);
}
