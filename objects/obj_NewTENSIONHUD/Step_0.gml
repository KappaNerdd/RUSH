//Extras
meterEnergy = scr_Approach(meterEnergy, trackChar.boostEnergy, 1);
sprite_index = scr_GetCharMeter();

#region //Shaking
	if !global.SimplifyVFX {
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
	for(var i = 0; i < 3; i++) {
		for(var m = 0; m < meterLimit; m++) {
			var _thresh = 5 * (m + 1) + (100 * i);
			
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
	
	for(var m = 0; m < meterLimit; m++) {
		if trackChar.rushMode && meterEnergy >= 300 {
			if !finishRush {
				scaled[m][2] = false;
				rushTimer[m][2] = 5 * m;
			} else {
				if m < meterLimit - 1 {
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
			if meterIndex < 5 {
				meterIndex += meterAnim;
			} else {
				meterIndex = 0;
			}
		} else {
			meterIndex = 4;
		}
	
		if iconFrames < 4 {
			iconFrames += iconAnim * _mult;
		} else {
			iconFrames = 0;
			
			with(instance_create_depth(-10000, 0, depth - 1, obj_TrickSparkles)) {
				baseX = other.iconX + random_range(-5, 5);
				baseY = other.iconY + random_range(-5, 5);
				image_speed = 0.5 * _mult;
			}
		}
	} else {
		if meterEnergy < 105 {
			iconFrames = 0;
		} else if meterEnergy >= 105 && meterEnergy < 205 {
			if iconFrames < 1.9 {
				iconFrames += iconAnim;
			} else {
				iconFrames = 0;
			}
		} else if meterEnergy >= 205 && meterEnergy < 300 {
			if iconFrames < 4 {
				iconFrames += iconAnim;
			} else {
				iconFrames = 0;
			}
		} else {
			iconFrames = 2;
		}
	}
#endregion