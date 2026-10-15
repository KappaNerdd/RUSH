display_set_gui_size(768, 432);

if scr_GetCamObjPosX(global.PlayerID.x) <= 235 && scr_GetCamObjPosY(global.PlayerID.y) >= 300 {
	image_alpha = lerp(image_alpha, 0.5, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

#region //Speed-o-meter
	if sMeter {
		var _meterX = lifeX + 8;
		var _meterY = lifeY - 8;
		var _ranX = random_range(-shaking, shaking);
		var _ranY = random_range(-shaking, shaking);
		var _index = 6 * (abs(global.PlayerID.vel) / 25);
		var _angle = 90 * (abs(global.PlayerID.vel) / 25);
		
		var _meter = spr_SpeedometerCir;
		var _fullMeter = spr_SpeedometerFull;
		var _arrowMeter = spr_SpeedometerArrow;
		
		if global.MIND {
			_meter = spr_SpeedometerCirHead;
			_fullMeter = spr_SpeedometerFullHead;
			_arrowMeter = spr_SpeedometerArrowHead;
		}
		
		var _fullSpr = _meter;
		
		if abs(global.PlayerID.vel) >= 25 {
			if sMeterIndex < 5 {
				sMeterIndex += sMeterAnim;
			} else {
				sMeterIndex = 0;
			}
			
			_index = sMeterIndex;
			_fullSpr = _fullMeter;
		} else {
			sMeterIndex = 0;
		}
		
		if 90 * (abs(global.PlayerID.vel) / 25) >= 90 {
			_angle = 90;
		}
		
		if !hurt {
			_ranX = 0;
			_ranY = 0;
		}
		
		draw_sprite_ext(_fullSpr, _index, _meterX + _ranX - 3, _meterY + _ranY + 3, 1, 1, 0, c_black, image_alpha);
		draw_sprite_ext(spr_SpeedometerCirOutline, global.MIND, _meterX + _ranX - 3, _meterY + _ranY + 3, 1, 1, 0, c_black, image_alpha);
		draw_sprite_ext(_arrowMeter, 0, _meterX + _ranY - 3, _meterY + _ranX + 3, 1, 1, _angle, c_black, image_alpha);
		draw_sprite_ext(_arrowMeter, 1, _meterX + _ranY + 3, _meterY + _ranX, 1, 1, _angle, c_black, image_alpha);
		
		draw_sprite_ext(_fullSpr, _index, _meterX + _ranX, _meterY + _ranY, 1, 1, 0, c_white, image_alpha);
		draw_sprite_ext(spr_SpeedometerCirOutline, global.MIND, _meterX + _ranX, _meterY + _ranY, 1, 1, 0, c_white, image_alpha);
		draw_sprite_ext(_arrowMeter, 0, _meterX + _ranY, _meterY + _ranX + 3, 1, 1, _angle, scr_AltRGB("p2"), image_alpha);
		draw_sprite_ext(_arrowMeter, 1, _meterX + _ranY, _meterY + _ranX + 3, 1, 1, _angle, c_white, image_alpha);
	}
#endregion

#region //Life Icons
	draw_sprite_ext(spr_HUDRushBall, 1, lifeX + iconX - 3, lifeY + iconY + 3, 1, 1, iconBallAngle, c_black, image_alpha);
	draw_sprite_ext(spr_HUDRushBall, 0, lifeX + iconX + 3, lifeY + iconY + 3, 1, 1, iconBallAngle, c_black, image_alpha);
	
	draw_sprite_ext(spr_HUDRushBall, 1, lifeX + iconX, lifeY + iconY, 1, 1, iconBallAngle, c_white, image_alpha);
	draw_sprite_ext(spr_HUDRushBall, 0, lifeX + iconX, lifeY + iconY, 1, 1, iconBallAngle, scr_AltRGB(), image_alpha);

	for(var i = 1; i >= 0; i--) {
		var _charX = lifeX + lengthdir_x(20, iconAngle + ((360 / 2)) * i);
		var _charY = lifeY + lengthdir_y(20, iconAngle + ((360 / 2)) * i);
		var _charCol = c_white;
		var _char = scr_GetCharLife(iconType);
		var _ranX = random_range(-shaking, shaking);
		var _ranY = random_range(-shaking, shaking);
		
		if !hurt {
			_ranX = 0;
			_ranY = 0;
		}
		
		if i == 1 {
			_char = scr_GetCharLife(iconType, "p2", global.PartnerChar);
			_charCol = c_ltgrey;
		}
		
		var _sprFull = sprite_get_number(_char);
		
		if iconFrames[i] < _sprFull {
			iconFrames[i] += iconAnim;
		} else {
			iconFrames[i] = 0;
		}
		
		draw_sprite_ext(_char, iconFrames[i], _charX + _ranX - 3, _charY + _ranY + 3, 1, 1, 0, c_black, image_alpha);
		draw_sprite_ext(_char, iconFrames[i], _charX + _ranX, _charY + _ranY, 1, 1, 0, _charCol, image_alpha);
	}
#endregion

#region //Health
	for(var h = 0; h < healthLimit; h++) {
		var _gap = 13;
		var _hpX = lifeX + 60 + (_gap * h);
		var _hpY = lifeY + 25;
		
		draw_sprite_ext(spr_HealthInactive, 0, _hpX - 3, _hpY + 3, 1, healthScale[h], 0, c_black, image_alpha);
	}

	for(var h = 0; h < healthLimit; h++) {
		var _gap = 13;
		var _hpX = lifeX + 60 + (_gap * h);
		var _hpY = lifeY + 25;
		var _ranX = random_range(-shaking, shaking);
		var _ranY = random_range(-shaking, shaking);
		
		if !hurt {
			_ranX = 0;
			_ranY = 0;
		}
		
		draw_sprite_ext(spr_HealthInactive, 0, _hpX, _hpY, 1, healthScale[h], 0, merge_colour(scr_AltRGB(), c_grey, 0.5), image_alpha);
		draw_sprite_ext(sprite_index, image_index, _hpX + _ranX, _hpY + _ranY, 1, healthScale[h] * otherScale[h], 0, merge_color(scr_AltRGB(), c_red, lowHealthThing), image_alpha);
	}
#endregion
