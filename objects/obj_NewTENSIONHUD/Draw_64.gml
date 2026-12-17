display_set_gui_size(768, 432);

if scr_GetCamObjPosX(global.PlayerID.x) <= 300 && scr_GetCamObjPosY(global.PlayerID.y) >= 390 {
	image_alpha = lerp(image_alpha, 0.25, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

var _gap = 8;

#region //Actual Meter
	for(var m = meterLimit; m > 0; m--) {
		var _mX = meterX + (_gap * m);
		var _mY = meterY + barY[m][0];
		var _ranX = random_range(-shaking, shaking);
		var _ranY = random_range(-shaking, shaking);
		var _meter = scr_GetCharMeter("player", global.PlayerChar, 1);

		if !boostShake {
			_ranX = 0;
			_ranY = 0;
		}
			
		draw_sprite_ext(_meter, image_index, _mX + _ranX - 3, _mY + _ranY + 3, 1, 1, meterAngle, c_black, image_alpha);
	}

	for(var m = meterLimit; m > 0; m--) {
		var _mX = meterX + (_gap * m);
		var _mY = meterY + barY[m][0];
		var _ranX = random_range(-shaking, shaking);
		var _ranY = random_range(-shaking, shaking);
		var _meter = scr_GetCharMeter("player", global.PlayerChar, 1);

		if !boostShake {
			_ranX = 0;
			_ranY = 0;
		}
			
		draw_sprite_ext(_meter, image_index, _mX + _ranX, _mY + _ranY, 1, 1, meterAngle, c_white, image_alpha);
	}

	for(var i = 0; i < 3; i++) {
		for(var m = meterLimit; m > 0; m--) {
			var _thresh = 5 * (m) + (100 * i);
			var _index = i + 2;
			var _mX = meterX + (_gap * m);
			var _mY = meterY + barY[m][0];
			var _ranX = random_range(-shaking, shaking);
			var _ranY = random_range(-shaking, shaking);
			
			if trackChar != noone && instance_exists(trackChar) {
				if trackChar.rushMode && meterEnergy >= 300 {
					_index = meterIndex;
				}
			}
			
			var _meter = scr_GetCharMeter("player", global.PlayerChar, _index);
			
			if !boostShake {
				_ranX = 0;
				_ranY = 0;
			}
			
			if meterEnergy >= _thresh {
				draw_sprite_ext(_meter, image_index, _mX + _ranX, _mY + _ranY, meterScale[m][i], meterScale[m][i], meterAngle, c_white, image_alpha);
			}
		}
	}
#endregion

#region //Icon
	var _iconSpr = scr_GetCharEmblem("player", global.PlayerChar, iconSpr);
	var _ranX = random_range(-shaking, shaking);
	var _ranY = random_range(-shaking, shaking);
	
	if trackChar != noone && instance_exists(trackChar) {
		if trackChar.rushMode && meterEnergy >= 300 {
			_iconSpr = scr_GetCharEmblemRush();
		}
	}
		
	if !boostShake {
		_ranX = 0;
		_ranY = 0;
	}
	
	draw_sprite_ext(_iconSpr, iconFrames, iconX + _ranX - 3, iconY + extraIconY + _ranY + 3, 1, 1, meterAngle, c_black, image_alpha);
	draw_sprite_ext(_iconSpr, iconFrames, iconX + _ranX, iconY + extraIconY + _ranY, 1, 1, meterAngle, c_white, image_alpha);
#endregion