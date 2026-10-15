#region //Debug Shit
	getCharacterControls();
	
	if action_Key {
		hurt = true;
		hurtHealthTimer = hurtHealthFrames;
		hurtHealthCheck = true;
	}
	
	if action3_Key {
		if !iconSwap {
			global.PlayerChar = global.SelectedPartner;
			global.PartnerChar = global.SelectedPlayer;
			iconBallAngle = 720;
		} else {
			global.PlayerChar = global.SelectedPlayer;
			global.PartnerChar = global.SelectedPartner;
		}
		
		iconSwap = !iconSwap;
		iconAngle = 360;
		obj_SFXManager.airDashSound = true;
	}
#endregion

#region //Actual Health
	var _hpPer = global.MaxHealth / healthLimit;
	fullHealth = lerp(fullHealth, global.Health, 0.1);
	
	if fullHealth > global.MaxHealth {
		fullHealth = global.MaxHealth;
	}

	for(var h = 0; h < healthLimit; h++) {
		var _hpBar = clamp(fullHealth - (h * _hpPer), 0, _hpPer);
		var _hpScale = _hpBar / _hpPer;
		
		otherScale[h] = lerp(otherScale[h], _hpScale, 0.15);
	}
#endregion

#region //Low Health
	if fullHealth <= global.MaxHealth / 2.25 {
		lowHealthGod = true;
		
		if !hurt {
			iconType = "low";
			iconAnim = 1 / 30;
		}
		
		if lowHealth {
			if lowHealthThing > 0 {
				lowHealthThing = scr_Approach(lowHealthThing, 0, 0.025);
			} else {
				lowHealth = false;
			}
		} else {
			if lowHealthThing < 1 {
				lowHealthThing = scr_Approach(lowHealthThing, 1, 0.025);
			} else {
				lowHealth = true;
			}
		}
	} else {
		lowHealth = false;
		lowHealthThing = scr_Approach(lowHealthThing, 0, 0.1);
		
		if lowHealthGod {
			lowHealthGod = false;
			iconType = "normal";
			iconAnim = 1 / 6;
		}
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
	if hurt {
		iconX = random_range(-shaking, shaking);
		iconY = random_range(-shaking, shaking);
	
		if hurtTimer > 0 {
			hurtTimer--;
		} else {
			hurt = false;
		}
	} else {
		iconX = 0;
		iconY = 0;
		hurtTimer = hurtFrames;
	}
	
	if hurtHealthTimer > 0 {
		hurtHealthTimer--;
		iconType = "hurt";
	} else {
		if hurtHealthCheck {
			hurtHealthCheck = false;
			iconType = "normal";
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
