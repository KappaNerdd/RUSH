ringsX = 20;
ringsY = 55;

twinkX = 20;
twinkY = 5;

textAngle = -5;

altRings = 0;

redTime = false;
redTimer = 0;
redTimeFrames = 30;
redTimeCol = c_white;

if global.MIND {
	sprite_index = scr_GetCharEmblem("player", global.PlayerChar, 4);
} else {
	sprite_index = scr_GetCharTrinket();
	image_speed = 0.25;
}

rankFrames = irandom(60);
rankAnim = 1 / 4;

rankCheck = 0;

rankX = 128;
rankY = 16;
rankScale = 1;

tracker = obj_StageTrackerSpeed;

hiding = true;
hideTimer = 0;
hideFrames = 15;
scaling = 0;

startX = 20;
startY = 55;

scr_FontCreate();
