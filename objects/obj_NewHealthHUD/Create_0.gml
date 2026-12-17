//Extras
x = -10000;
depth = -5;
shaking = 5;

if global.MIND {
	sprite_index = spr_HealthActiveHead;
	inactive = spr_HealthInactiveHead;
	outline = spr_HealthOutlineHead;
} else {
	inactive = spr_HealthInactive;
	outline = spr_HealthOutline;
}

//Positions
lifeX = 45;
lifeY = 432 - 60;

//Actual Health
for(var l = 0; l < 2; l++) {
	healthLimit[l] = 8;
	
	if l == 0 {
		fullHealth[l] = global.Health;
	} else {
		fullHealth[l] = global.PHealth;
	}
	
	iconX[l] = 0;
	iconY[l] = 0;
	
	//Low Health
	lowHealth[l] = false;
	lowHealthThing[l] = 0;
	lowHealthGod[l] = false;
	
	//Getting Hurt
	hurt[l] = false;
	hurtTimer[l] = 0;
	hurtFrames[l] = 12;
	hurtHealthTimer[l] = 0;
	hurtHealthFrames[l] = 45;
	hurtHealthCheck[l] = false;
	
	for(var h = 0; h < healthLimit[l]; h++) {
		#region //Health Bar Scale
			switch(h) {
				case 0: healthScale[h][l] = 1; break;
				case 1: healthScale[h][l] = 1.25; break;
				case 2: healthScale[h][l] = 1.5; break;
				case 3: healthScale[h][l] = 1.75; break;
			
				default: healthScale[h][l] = 2; break;
			}
		#endregion
		
		if l == 0 {
			healthCheck[h][l] = (global.MaxHealth / healthLimit[l]) * h;
		} else {
			healthCheck[h][l] = (global.PMaxHealth / healthLimit[l]) * h;
		}
		
		prevHealthScale[h][l] = healthScale[h];
		otherScale[h][l] = 0;
		
		hiding[h][l] = true;
		hideScale[h][l] = 0;
		hideTimer[h][l] = 0;
	}
}

//Life Icon
iconAngle = 180;
iconBallAngle = 0;
iconSwap = false;
iconSwapped = false;
iconSwapScale = 1;

for(var l = 0; l < 2; l++) {
	iconType[l] = "normal";
	iconAnim[l] = 1 / 6;
}

for(var c = 1; c >= 0; c--) {
	iconFrames[c] = 0;
}

//Speed-o-meter
if !instance_exists(obj_StageTrackerAction) {
	sMeter = false;
} else {
	sMeter = false;
}

sMeterVerti = false;
sMeterIndex = 0;
sMeterAnim = 1 / 6;