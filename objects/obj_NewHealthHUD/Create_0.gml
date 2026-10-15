//Extras
x = -10000;
depth = -5;
shaking = 5;

with(instance_create_depth(-10000, 0, 0, obj_NewTENSIONHUD)) {
	trackChar = global.PlayerID;
}

//Positions
lifeX = 60;
lifeY = 432 - 60;

//Actual Health
healthLimit = 8;
fullHealth = global.Health;

lowHealth = false;
lowHealthThing = 0;
lowHealthGod = false;

for(var h = 0; h < healthLimit; h++) {
	#region //Health Bar Scale
		switch(h) {
			case 0: healthScale[h] = 1; break;
			case 1: healthScale[h] = 1.25; break;
			case 2: healthScale[h] = 1.5; break;
			case 3: healthScale[h] = 1.75; break;
			
			default: healthScale[h] = 2; break;
		}
	#endregion
	
	healthCheck[h] = (global.MaxHealth / healthLimit) * (h);
	prevHealthScale[h] = healthScale[h];
	otherScale[h] = 0;
}

//Getting Hurt
hurt = false;
hurtTimer = 0;
hurtFrames = 12;
hurtHealthTimer = 0;
hurtHealthFrames = 45;
hurtHealthCheck = false;

//Life Icon
iconX = 0;
iconY = 0;
iconAngle = 180;
iconBallAngle = 0;
iconSwap = false;
iconType = "normal";
iconAnim = 1 / 6;

for(var c = 1; c >= 0; c--) {
	iconFrames[c] = 0;
}

//Speed-o-meter
if !instance_exists(obj_StageTrackerAction) {
	sMeter = true;
} else {
	sMeter = false;
}

sMeterVerti = false;
sMeterIndex = 0;
sMeterAnim = 1 / 6;