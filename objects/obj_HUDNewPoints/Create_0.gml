pointsX = 20;
pointsY = 25;

scoreX = 20;
scoreY = 5;

textAngle = -5;

altScore = 0;

rankFrames = irandom(60);
rankAnim = 1 / 4;

rankCheck = 0;

rankX = 200;
rankY = 22;
rankScale = 1;

tracker = obj_StageTrackerSpeed;

hiding = true;
hideTimer = 0;
hideFrames = 0;
scaling = 0;

startX = 20;
startY = 25;

scr_FontCreate();

if !global.MIND {
	if global.Girly {
		sprite_index = spr_HUDPointsNewL;
	} else {
		sprite_index = spr_HUDPointsNewK;
	}
} else {
	if global.Girly {
		sprite_index = spr_HUDPointsNewHeadL
	} else {
		sprite_index = spr_HUDPointsNewHeadK;
	}
}