#region //Debug Shit
	getCharacterControls();
	
	if action_Key {
		
	}
#endregion

#region //Actual Health
	for(var l = 0; l < 2; l++) {
		var _hpCheck = global.Health;
		var _hpMaxCheck = global.MaxHealth;
		
		if iconSwap {
			if l == 0 {
				_hpCheck = global.PHealth;
				_hpMaxCheck = global.PMaxHealth;
			} else if l == 1 {
				_hpCheck = global.Health;
				_hpMaxCheck = global.MaxHealth;
			}
		} else {
			if l == 1 {
				_hpCheck = global.PHealth;
				_hpMaxCheck = global.PMaxHealth;
			}
		}
		
		var _hpPer = _hpMaxCheck / healthLimit[l];
		
		fullHealth[l] = lerp(fullHealth[l], _hpCheck, 0.1);
	
		if fullHealth[l] > _hpMaxCheck {
			fullHealth[l] = _hpMaxCheck;
		}

		for(var h = 0; h < healthLimit[l]; h++) {
			var _hpBar = clamp(fullHealth[l] - (h * _hpPer), 0, _hpPer);
			var _hpScale = _hpBar / _hpPer;
		
			otherScale[h][l] = lerp(otherScale[h][l], _hpScale, 0.15);
			
			if hiding[h][l] != global.DisableHUD {
				hideTimer[h][l] = 5 * h;
				hiding[h][l] = global.DisableHUD;
			}

			if hideTimer[h][l] > 0 {
				hideTimer[h][l]--;
			} else {
				if hiding[h][l] {
					hideScale[h][l] = ease(hideScale[h][l], 0, 0.3, Easings.CUBE_IO);
				} else {
					hideScale[h][l] = ease(hideScale[h][l], 1, 0.3, Easings.CUBE_IO);
				}
			}
		}
		
		#region //Low Health
			if _hpCheck <= _hpMaxCheck / 2.5 {
				lowHealthGod[l] = true;
		
				if !hurt[l] {
					iconType[l] = "low";
					iconAnim[l] = 1 / 30;
				}
		
				if lowHealth[l] {
					if lowHealthThing[l] > 0 {
						lowHealthThing[l] = scr_Approach(lowHealthThing[l], 0, 0.025);
					} else {
						lowHealth[l] = false;
					}
				} else {
					if lowHealthThing[l] < 1 {
						lowHealthThing[l] = scr_Approach(lowHealthThing[l], 1, 0.025);
					} else {
						lowHealth[l] = true;
					}
				}
			} else {
				lowHealth[l] = false;
				lowHealthThing[l] = scr_Approach(lowHealthThing[l], 0, 0.1);
		
				if lowHealthGod[l] {
					lowHealthGod[l] = false;
					iconType[l] = "normal";
					iconAnim[l] = 1 / 6;
				}
			}
		#endregion
	}
#endregion



#region //Life Icon
	iconAngle = scr_Approach(iconAngle, 180, 8);
	
	if !iconSwap {
		iconBallAngle = lerp(iconBallAngle, 0, 0.15);
	} else {
		iconBallAngle = lerp(iconBallAngle, 360, 0.15);
	}
#endregion

#region //Check if hurt
	for(var l = 0; l < 2; l++) {
		if hurt[l] {
			iconX[l] = random_range(-shaking, shaking);
			iconY[l] = random_range(-shaking, shaking);
	
			if hurtTimer[l] > 0 {
				hurtTimer[l]--;
			} else {
				hurt[l] = false;
			}
		} else {
			iconX[l] = 0;
			iconY[l] = 0;
			hurtTimer[l] = hurtFrames[l];
		}
	
	
		if hurtHealthTimer[l] > 0 {
			hurtHealthTimer[l]--;
			iconType[l] = "hurt";
		} else {
			if hurtHealthCheck[l] {
				hurtHealthCheck[l] = false;
				iconType[l] = "normal";
			}
		}
	}
#endregion

#region //Extra Shit
	if !global.SimplifyVFX {
		image_speed = 1;
		shaking = 3;
	} else {
		image_speed = 0;
		image_index = 0;
		shaking = 0;
	}
#endregion
