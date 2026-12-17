//Extra Shit
x = -10000;

if global.MIND {
	sprite_index = spr_EmblemKappa1stHead;
}

//Text Shit
textX = 700;
textY = 110;
extraTextY = 0;
addedY = 0;
textWhite = false;
textWhiteTimer = 5;
numberScale = 1;

//Checks
trickChar = noone;
giveScore = true;
charTrick = 1;

//Complete
completed = false;
completeSpinTimer = 30;
completeTimer = 15;

//Star Combo
starComboTimer = 25;
starCombo = false;

//Die
died = false;
dyingTimer = 1;
diedTimer = 45;

//Icons
iconLimit = 6;

for(var i = 0; i < iconLimit; i++) {
	iconAngle[i] = 0;
	startIX[i] = -100;
	startIY[i] = textY;
	iconBoost[i] = false;
	iconFrames[i] = 0;
	iconAnim[i] = (1 / 12) * random_range(0.5, 2);
}

iconSpr = 1;
iconWhite = false;
iconWhiteTimer = 10;
changeAngle = 0;

iconThreshX = obj_NewTENSIONHUD.iconX;
iconThreshY = obj_NewTENSIONHUD.iconY;

scr_FontCreate();