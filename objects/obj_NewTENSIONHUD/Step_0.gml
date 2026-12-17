//Extras
if trackChar != noone && instance_exists(trackChar) {
	meterEnergy = scr_Approach(meterEnergy, trackChar.boostEnergy, 2);
}

#region //Shaking
	if !global.SimplifyVFX && !trackChar.rushMode {
		shaking = 3;
	} else {
		shaking = 0;
	}

	if boostShake {
		if boostShakeTimer > 0 {
			boostShakeTimer--;
		} else {
			boostShake = false;
		}
	} else {
		boostShakeTimer = boostShakeFrames;
	}
#endregion

#region //Actual Meter
	for(var m = 0; m <= meterLimit; m++) {
		if hiding[m][0] != global.DisableHUD {
			iconTimer = 45;
			barTimer[m][0] = 2 * m;
			hiding[m][0] = global.DisableHUD;
		}

		if barTimer[m][0] > 0 {
			barTimer[m][0]--;
		} else {
			if hiding[m][0] {
				barY[m][0] = ease(barY[m][0], 50, 0.3, Easings.CUBE_IO);
			} else {
				barY[m][0] = ease(barY[m][0], 0, 0.3, Easings.CUBE_IO);
			}
		}
	}

	for(var i = 0; i < 3; i++) {
		for(var m = 0; m <= meterLimit; m++) {
			var _thresh = 5 * (m) + (100 * i);
			
			if meterEnergy >= _thresh {
				meterScale[m][i] = scr_Approach(meterScale[m][i], 1, 0.2); 
			} else {
				meterScale[m][i] = 3;
			}
		}
	}
	
	if !finishRush {
		if otherRushTimer > 0 {
			otherRushTimer--;
		} else {
			finishRush = true;
		}
	}
	
	for(var m = 0; m <= meterLimit; m++) {
		if trackChar != noone && instance_exists(trackChar) {
			if trackChar.rushMode && meterEnergy >= 300 {
				if !finishRush {
					scaled[m][2] = false;
					rushTimer[m][2] = 5 * m;
				} else {
					if m < meterLimit {
						if rushTimer[m][2] > 0 {
							rushTimer[m][2]--;
						} else {
							if !scaled[m][2] {
								scaled[m][2] = true;
								meterScale[m][2] = 3;
							}
						}
					} else {
						if rushTimer[m][2] > 0 {
							rushTimer[m][2]--;
						} else {
							if !scaled[m][2] {
								scaled[m][2] = true;
								meterScale[m][2] = 3;
								finishRush = false;
								otherRushTimer = otherRushFrames;
							}
						}
					}
				}
			} else {
				otherRushTimer = otherRushFrames;
				rushTimer[m][2] = 5 * m;
				scaled[m][2] = false;
				finishRush = false;
			}
		}
	}
	
	if trackChar != noone && instance_exists(trackChar) {
		if trackChar.rushMode && meterEnergy >= 300 {
			var _mult = 8;
		
			if trackChar.rushModeTimer <= 200 && trackChar.rushModeTimer > 100 {
				_mult = 4;
			} else if trackChar.rushModeTimer <= 100 && trackChar.rushModeTimer > 50 {
				_mult = 2;
			} else if trackChar.rushModeTimer <= 50 {
				_mult = 1;
			}
		
			if !global.SimplifyVFX {
				if meterTimer > 0 {
					meterTimer--;
				} else {
					meterTimer = 6;
					
					if meterIndex < 5 {
						meterIndex++;
					} else {
						meterIndex = 1;
					}
				}
			} else {
				meterIndex = 5;
			}
	
			if iconFrames < 4 {
				iconFrames += iconAnim * _mult;
			} else {
				iconFrames = 0;
			
				with(instance_create_depth(-10000, 0, depth - 1, obj_TrickSparkles)) {
					baseX = other.iconX + random_range(-5, 5);
					baseY = other.iconY + other.extraIconY + random_range(-5, 5);
					image_speed = 0.5 * _mult;
				}
			}
		} else {
			if meterEnergy < 105 {
				iconSpr = 1;
			} else if meterEnergy >= 105 && meterEnergy < 205 {
				iconSpr = 2;
			} else if meterEnergy >= 205 && meterEnergy < 300 {
				iconSpr = 3;
			} else {
				iconSpr = 4;
			}
			
			
			var _spr = scr_GetCharEmblem("player", global.PlayerChar, iconSpr);
			var _sprLim = sprite_get_number(_spr);
			
			if iconFrames < _sprLim {
				iconFrames += iconAnim;
			} else {
				iconFrames = 0;
			}
		}
	}
#endregion

#region //Extra Timer
	if iconTimer > 0 {
		iconTimer--;
	} else {
		if hiding[0][0] {
			extraIconY = ease(extraIconY, 50, 0.3, Easings.CUBE_IO);
		} else {
			extraIconY = ease(extraIconY, 0, 0.3, Easings.CUBE_IO);
		}
	}
	
	meterAngle = lerp(meterAngle, 0, 0.15);
#endregion
