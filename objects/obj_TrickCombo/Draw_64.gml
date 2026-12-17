display_set_gui_size(768, 432);

var _trickFont = scr_FontAnim();
var _trickNum = charTrick;
var _iconSprite = scr_GetCharEmblem("player", global.PlayerChar, 3);
var _iconFrames = 0;
var _thresh = 425;

if !global.MIND {
	_trickFont = global.CounterFont;
}

if _trickNum >= iconLimit {
	_iconSprite = scr_GetCharEmblemRush();
} else {
	if _trickNum < iconLimit / 1.5 && _trickNum >= iconLimit / 3 {
		_iconFrames = 1;
		iconSpr = 2;
	} else if _trickNum >= iconLimit / 1.5 {
		_iconFrames = 2;
		iconSpr = 3;
	} else {
		iconSpr = 1;
	}
}

if scr_GetCamObjPosX(global.PlayerID.x) >= 620 && scr_GetCamObjPosY(global.PlayerID.y) <= 100 {
	image_alpha = lerp(image_alpha, 0.5, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

//New Shit
draw_set_font(_trickFont);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
	draw_text_transformed_color(textX + 3, extraTextY + textY - 3, string(_trickNum), numberScale, numberScale, 0, c_black, c_black, c_black, c_black, image_alpha);
	draw_text_transformed_color(textX, extraTextY + textY, string(_trickNum), numberScale, numberScale, 0, c_white, c_white, scr_AltRGB(), scr_AltRGB(), image_alpha);
	
	if textWhite && textWhiteTimer > 0 {
		gpu_set_fog(true, c_white, 0, 1);
			draw_text_transformed_color(textX, extraTextY + textY, string(_trickNum), numberScale, numberScale, 0, c_white, c_white, scr_AltRGB(), scr_AltRGB(), image_alpha);
		gpu_set_fog(false, c_black, 0, 1);
	}
	
	if !global.MIND {
		draw_set_font(global.CounterWhiteFont);
			draw_text_transformed_color(textX, extraTextY + textY, string(_trickNum), numberScale, numberScale, 0, c_white, c_white, c_white, c_white, image_alpha);
		draw_set_font(_trickFont);
	}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(global.font_main);

for(var i = 0; i < iconLimit; i++) {
	var _altFrames = image_index;
	
	if _trickNum >= iconLimit {
		_iconFrames = iconFrames[i];
		_altFrames = iconFrames[i];
	} else {
		if !global.MIND {
			_altFrames = iconSpr - 1;
		}
		
		_iconSprite = scr_GetCharEmblem("player", global.PlayerChar, iconSpr);
	}
	
	if startIY[i] < iconThreshY {
		draw_sprite_ext(_iconSprite, _altFrames, startIX[i] + 3, startIY[i] - 3, 1, 1, 0, c_black, image_alpha);
		draw_sprite_ext(_iconSprite, _altFrames, startIX[i], startIY[i], 1, 1, 0, c_white, image_alpha);
	
		if iconWhite && !completed && !died {
			gpu_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(_iconSprite, _altFrames, startIX[i], startIY[i], 1, 1, 0, c_white, image_alpha);
			gpu_set_fog(false, c_black, 0, 1);
		}
	}
}

#region //Old Shit
	/*
	//Icons
	if startI1X >= _thresh {
		draw_sprite_ext(_iconSprite, _iconFrames, startI1X + 3, startI1Y + 3, 1.5, 1.5, 0, c_black, image_alpha);
		draw_sprite_ext(_iconSprite, _iconFrames, startI1X, startI1Y, 1.5, 1.5, 0, c_white, image_alpha);
	
		if iconWhite && !completed && !died {
			gpu_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(_iconSprite, _iconFrames, startI1X, startI1Y, 1.5, 1.5, 0, c_white, image_alpha);
			gpu_set_fog(false, c_black, 0, 1);
		}
	}

	if startI2X >= _thresh {
		draw_sprite_ext(_iconSprite, _iconFrames, startI2X + 3, startI2Y + 3, 1.5, 1.5, 0, c_black, image_alpha);
		draw_sprite_ext(_iconSprite, _iconFrames, startI2X, startI2Y, 1.5, 1.5, 0, c_white, image_alpha);
	
		if iconWhite && !completed && !died {
			gpu_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(_iconSprite, _iconFrames, startI2X, startI2Y, 1.5, 1.5, 0, c_white, image_alpha);
			gpu_set_fog(false, c_black, 0, 1);
		}
	}

	if startI3X >= _thresh {
		draw_sprite_ext(_iconSprite, _iconFrames, startI3X + 3, startI3Y + 3, 1.5, 1.5, 0, c_black, image_alpha);
		draw_sprite_ext(_iconSprite, _iconFrames, startI3X, startI3Y, 1.5, 1.5, 0, c_white, image_alpha);
	
		if iconWhite && !completed && !died {
			gpu_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(_iconSprite, _iconFrames, startI3X, startI3Y, 1.5, 1.5, 0, c_white, image_alpha);
			gpu_set_fog(false, c_black, 0, 1);
		}
	}

	if startI4X >= _thresh {
		draw_sprite_ext(_iconSprite, _iconFrames, startI4X + 3, startI4Y + 3, 1.5, 1.5, 0, c_black, image_alpha);
		draw_sprite_ext(_iconSprite, _iconFrames, startI4X, startI4Y, 1.5, 1.5, 0, c_white, image_alpha);
	
		if iconWhite && !completed && !died {
			gpu_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(_iconSprite, _iconFrames, startI4X, startI4Y, 1.5, 1.5, 0, c_white, image_alpha);
			gpu_set_fog(false, c_black, 0, 1);
		}
	}

	if startI5X >= _thresh {
		draw_sprite_ext(_iconSprite, _iconFrames, startI5X + 3, startI5Y + 3, 1.5, 1.5, 0, c_black, image_alpha);
		draw_sprite_ext(_iconSprite, _iconFrames, startI5X, startI5Y, 1.5, 1.5, 0, c_white, image_alpha);
	
		if iconWhite && !completed && !died {
			gpu_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(_iconSprite, _iconFrames, startI5X, startI5Y, 1.5, 1.5, 0, c_white, image_alpha);
			gpu_set_fog(false, c_black, 0, 1);
		}
	}

	if startI6X >= _thresh {
		draw_sprite_ext(_iconSprite, _iconFrames, startI6X + 3, startI6Y + 3, 1.5, 1.5, 0, c_black, image_alpha);
		draw_sprite_ext(_iconSprite, _iconFrames, startI6X, startI6Y, 1.5, 1.5, 0, c_white, image_alpha);
	
		if iconWhite && !completed && !died {
			gpu_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(_iconSprite, _iconFrames, startI6X, startI6Y, 1.5, 1.5, 0, c_white, image_alpha);
			gpu_set_fog(false, c_black, 0, 1);
		}
	}*/
#endregion