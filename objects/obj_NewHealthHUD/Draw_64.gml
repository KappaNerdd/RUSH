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
		
		if !hurt[0] {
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
	/*draw_sprite_ext(spr_HUDRushBall, 1, lifeX + iconX - 3, lifeY + iconY + 3 + 10, 1, 1, iconBallAngle, c_black, image_alpha);
	draw_sprite_ext(spr_HUDRushBall, 0, lifeX + iconX + 3, lifeY + iconY + 3 + 10, 1, 1, iconBallAngle, c_black, image_alpha);
	
	draw_sprite_ext(spr_HUDRushBall, 1, lifeX + iconX, lifeY + iconY + 10, 1, 1, iconBallAngle, c_white, image_alpha);
	draw_sprite_ext(spr_HUDRushBall, 0, lifeX + iconX, lifeY + iconY + 10, 1, 1, iconBallAngle, scr_AltRGB(), image_alpha);
	*/
	
	if global.PartnerID == noone {
		var _charX = lifeX - 10;
		var _charY = lifeY + 20;
		var _charCol = c_white;
		var _char = scr_GetCharLife(iconType[0]);
		var _ranX = random_range(-shaking, shaking);
		var _ranY = random_range(-shaking, shaking);
		
		if !hurt[0] {
			_ranX = 0;
			_ranY = 0;
		}
		
		var _sprFull = sprite_get_number(_char);
		
		if iconFrames[0] < _sprFull {
			iconFrames[0] += iconAnim[0];
		} else {
			iconFrames[0] = 0;
		}
		
		draw_sprite_ext(_char, iconFrames[0], _charX + _ranX - 3, _charY + _ranY + 3, hideScale[0][0], hideScale[0][0], (-1 + hideScale[0][0]) * 360, c_black, image_alpha);
		draw_sprite_ext(_char, iconFrames[0], _charX + _ranX, _charY + _ranY, hideScale[0][0], hideScale[0][0], (-1 + hideScale[0][0]) * 360, _charCol, image_alpha);
	} else {
		for(var i = 1; i >= 0; i--) {
			var _charX = lifeX + lengthdir_x(18, 22 + iconAngle + ((360 / 2)) * i);
			var _charY = lifeY + lengthdir_y(18, 22 + iconAngle + ((360 / 2)) * i) + 20;
			var _charCol = c_white;
			var _char = scr_GetCharLife(iconType[0]);
			var _ranX = random_range(-shaking, shaking);
			var _ranY = random_range(-shaking, shaking);
			var _scale = hideScale[i * 3][0];
		
			if !hurt[i] {
				_ranX = 0;
				_ranY = 0;
			}
		
			if i == 1 {
				var _iconTimer = 0;
				
				if global.PlayerID != noone && instance_exists(global.PlayerID) && !global.PartnerDead {
					_iconTimer = global.PlayerID.swapTimer / global.PlayerID.swapFrames;
					
					if global.PlayerID.swapTimer <= 0 && iconSwapped {
						iconSwapped = false;
						iconSwapScale = 2;
						scr_PlaySound(snd_Appear);
					}
					
					iconSwapScale = lerp(iconSwapScale, 1, 0.15);
					_scale = hideScale[i * 3][0] * iconSwapScale;
				}
				
				_char = scr_GetCharLife(iconType[1], "p2", global.PartnerChar);
				_charCol = merge_color(c_white, c_black, 0.25 + (0.75 * _iconTimer));
			}
		
			var _sprFull = sprite_get_number(_char);
		
			if iconFrames[i] < _sprFull {
				iconFrames[i] += iconAnim[i];
			} else {
				iconFrames[i] = 0;
			}
		
			draw_sprite_ext(_char, iconFrames[i], _charX + _ranX - 3, _charY + _ranY + 3, _scale, _scale, (-1 + hideScale[i * 3][0]) * 360, c_black, image_alpha);
			draw_sprite_ext(_char, iconFrames[i], _charX + _ranX, _charY + _ranY, _scale, _scale, (-1 + hideScale[i * 3][0]) * 360, _charCol, image_alpha);
		}
	}
#endregion

#region //Health
	var _gap = 12;

	if global.PartnerID == noone {
		for(var h = 0; h < healthLimit[0]; h++) {
			var _hpX = lifeX + 35 + (_gap * h);
			var _hpY = lifeY + 25;
		
			draw_sprite_ext(inactive, image_index, _hpX - 3, _hpY + 3, 1, healthScale[h][0] * hideScale[h][0], 0, c_black, image_alpha);
		}
		
		for(var h = 0; h < healthLimit[0]; h++) {
			var _hpX = lifeX + 35 + (_gap * h);
			var _hpY = lifeY + 25;
			var _ranX = random_range(-shaking, shaking);
			var _ranY = random_range(-shaking, shaking);
			var _hpAltCol = scr_AltRGB();
		
			if !hurt[0] {
				_ranX = 0;
				_ranY = 0;
			}
		
			draw_sprite_ext(inactive, image_index, _hpX, _hpY, 1, healthScale[h][0] * hideScale[h][0], 0, merge_colour(_hpAltCol, c_grey, 0.5), image_alpha);
			draw_sprite_ext(sprite_index, image_index, _hpX + _ranX, _hpY + _ranY, 1, healthScale[h][0] * otherScale[h][0] * hideScale[h][0], 0, merge_color(_hpAltCol, c_red, lowHealthThing[0]), image_alpha);
			draw_sprite_ext(outline, image_index, _hpX + _ranX, _hpY + _ranY, 1, healthScale[h][0] * hideScale[h][0], 0, c_white, image_alpha);
		}
	} else {
		for(var l = 1; l >= 0; l--) {
			var _fullX = lengthdir_x(6, 45 + iconAngle + ((360 / 2) * l));
			var _fullY = lengthdir_y(6, 45 + iconAngle + ((360 / 2) * l));
		
			for(var h = 0; h < healthLimit[0]; h++) {
				var _hpX = _fullX + lifeX + 60 + (_gap * h);
				var _hpY = _fullY + lifeY + 25;
		
				draw_sprite_ext(inactive, image_index, _hpX - 3, _hpY + 3, 1, healthScale[h][0] * hideScale[h][0], 0, c_black, image_alpha);
			}
		}
	
		for(var l = 1; l >= 0; l--) {
			var _fullX = lengthdir_x(6, 45 + iconAngle + ((360 / 2) * l));
			var _fullY = lengthdir_y(6, 45 + iconAngle + ((360 / 2) * l));
		
			for(var h = 0; h < healthLimit[l]; h++) {
				var _hpX = _fullX + lifeX + 60 + (_gap * h);
				var _hpY = _fullY + lifeY + 25;
				var _ranX = random_range(-shaking, shaking);
				var _ranY = random_range(-shaking, shaking);
				var _hpCol = "player";
			
				if l == 1 {
					_hpCol = "p2";
				}
			
				var _hpAltCol = scr_AltRGB(_hpCol);
			
				if l == 1 && global.Player2Con == 13 {
					_hpAltCol = merge_color(scr_AltRGB(_hpCol), c_black, 0.5); //D-K! DONKEY KONG!!! (I original used the c_dkgrey color, but I changed it and now this joke doesn't work anymore.)
				}
		
				if !hurt[l] {
					_ranX = 0;
					_ranY = 0;
				}
		
				draw_sprite_ext(inactive, image_index, _hpX, _hpY, 1, healthScale[h][l] * hideScale[h][l], 0, merge_colour(_hpAltCol, c_grey, 0.5), image_alpha);
				draw_sprite_ext(sprite_index, image_index, _hpX + _ranX, _hpY + _ranY, 1, healthScale[h][l] * otherScale[h][l] * hideScale[h][l], 0, merge_color(_hpAltCol, c_red, lowHealthThing[l]), image_alpha);
				draw_sprite_ext(outline, image_index, _hpX + _ranX, _hpY + _ranY, 1, healthScale[h][l] * hideScale[h][l], 0, c_white, image_alpha);
			}
		}
	}
#endregion
