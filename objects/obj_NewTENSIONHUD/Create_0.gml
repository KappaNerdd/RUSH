//Extra Shit
depth = -6;
x = -100000;
image_speed = 1;
image_index = 0;
trackChar = noone;

if global.MIND {
	sprite_index = spr_MeterKappaEmptyHead;
}

//Meter Pos
if global.PartnerID != noone {
	meterX = 92;
} else {
	meterX = 72;
}

meterY = 432 - 15;

//Shaking
boostShake = false;
boostShakeTimer = 0;
boostShakeFrames = 30;
shaking = 3;

//Actual Meter
meterLimit = 20;
meterEnergy = 0;
meterIndex = 1;
meterAnim = 1 / 5;
meterTimer = 6;
meterAngle = 0;

finishRush = false;
otherRushTimer = 0;
otherRushFrames = 90;

for(var i = 0; i < 3; i++) {
	for(var m = 0; m <= meterLimit; m++) {
		meterScale[m][i] = 3;
		scaled[m][2] = false;
		rushTimer[m][2] = 0;
		barY[m][0] = 0;
		barTimer[m][0] = 0;
		hiding[m][0] = true;
	}
}

//Icon Shit
iconSpr = 1;
iconFrames = 0;
iconAnim = 1 / 12;
iconX = meterX + (8 * meterLimit) + 26;
iconY = meterY;
extraIconY = 0;
iconTimer = 0;
iconFrames = 45;
