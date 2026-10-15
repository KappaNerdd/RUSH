//Extra Shit
depth = -6;
x = -100000;
image_speed = 0;
image_index = 0;
trackChar = noone;

//Meter Pos
meterX = 115;
meterY = 432 - 15;

//Shaking
boostShake = false;
boostShakeTimer = 0;
boostShakeFrames = 30;
shaking = 3;

//Actual Meter
meterLimit = 20;
meterEnergy = 0;
meterIndex = 0;
meterAnim = 1 / 5;

finishRush = false;
otherRushTimer = 0;
otherRushFrames = 90;

for(var i = 0; i < 3; i++) {
	for(var m = 0; m < meterLimit; m++) {
		meterScale[m][i] = 3;
		
		scaled[m][2] = false;
		rushTimer[m][2] = 0;
	}
}

//Icon Shit
iconFrames = 0;
iconAnim = 1 / 12;
iconX = meterX + (10 * meterLimit) + 20;
iconY = meterY;
