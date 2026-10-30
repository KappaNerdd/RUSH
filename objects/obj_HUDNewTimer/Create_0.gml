global.GameTime = 0;
global.countUp = false;

clockX = 854 - 20;
clockY = 25;

timeX = -20;
timeY = 5;

textAngle = 5;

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

scr_FontCreate();