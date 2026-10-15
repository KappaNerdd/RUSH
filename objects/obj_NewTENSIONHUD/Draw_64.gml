display_set_gui_size(768, 432);

if scr_GetCamObjPosX(global.PlayerID.x) <= 300 && scr_GetCamObjPosY(global.PlayerID.y) >= 330 {
	image_alpha = lerp(image_alpha, 0.25, 0.5);
} else {
	image_alpha = lerp(image_alpha, 1, 0.25);
}

#region //Actual Meter
	for(var m = meterLimit - 1; m > 0; m--) {
		var _gap = 10;
		var _mX = meterX + (_gap * m);
		var _mY = meterY;
			
		draw_sprite_ext(sprite_index, 0, _mX - 3, _mY + 3, 1, 1, 0, c_black, image_alpha);
	}

	for(var m = meterLimit - 1; m > 0; m--) {
		var _gap = 10;
		var _mX = meterX + (_gap * m);
		var _mY = meterY;
			
		draw_sprite_ext(sprite_index, 0, _mX, _mY, 1, 1, 0, c_white, image_alpha);
	}

	for(var i = 0; i < 3; i++) {
		for(var m = meterLimit - 1; m > 0; m--) {
			var _thresh = 5 * (m + 1) + (100 * i);
			var _gap = 10;
			var _index = i + 1;
			var _mX = meterX + (_gap * m);
			var _mY = meterY;
			var _ranX = random_range(-shaking, shaking);
			var _ranY = random_range(-shaking, shaking);
			
			if trackChar.rushMode && meterEnergy >= 300 {
				_index = meterIndex;
			}
			
			if !boostShake {
				_ranX = 0;
				_ranY = 0;
			}
			
			if meterEnergy >= _thresh {
				draw_sprite_ext(sprite_index, _index, _mX + _ranX, _mY + _ranY, meterScale[m][i], meterScale[m][i], 0, c_white, image_alpha);
			}
		}
	}
	
	//draw_text(meterX, meterY, string(trackChar.boostEnergy));
#endregion

#region //Icon
	var _iconSpr = scr_GetCharEmblem();
	var _ranX = random_range(-shaking, shaking);
	var _ranY = random_range(-shaking, shaking);
	
	if trackChar.rushMode && meterEnergy >= 300 {
		_iconSpr = scr_GetCharEmblemRush();
	}
		
	if !boostShake {
		_ranX = 0;
		_ranY = 0;
	}
	
	draw_sprite_ext(_iconSpr, iconFrames, iconX + _ranX - 3, iconY + _ranY + 3, 1, 1, 0, c_black, image_alpha);
	draw_sprite_ext(_iconSpr, iconFrames, iconX + _ranX, iconY + _ranY, 1, 1, 0, c_white, image_alpha);
#endregion