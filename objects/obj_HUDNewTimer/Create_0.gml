clockX = 854 - 20;
clockY = 25;

timeX = -20;
timeY = 5;

textAngle = 5;

redTime = false;
redTimer = 0;
redTimeFrames = 30;
redTimeCol = c_white;

if global.MIND {
	sprite_index = spr_HUDClockNewHead;
}

rankFrames = irandom(60);
rankAnim = 1 / 4;

rankCheck = 0;

rankX = -207;
rankY = 23;
rankScale = 1;

tracker = obj_StageTrackerSpeed;

hiding = true;
hideTimer = 0;
hideFrames = 0;
scaling = 0;

startX = 854 - 20;
startY = 25;

scr_FontCreate();