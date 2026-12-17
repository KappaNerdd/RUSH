eggmanX = 20;
eggmanY = 85;

enemyX = 20;
enemyY = 5;

textAngle = -5;

altEnemy = 0;

if global.MIND {
	sprite_index = spr_HUDEnemyNewHead;
}

rankFrames = irandom(60);
rankAnim = 1 / 4;

rankCheck = 0;

rankX = 99;
rankY = 13;
rankScale = 1;

tracker = obj_StageTrackerSpeed;

hiding = true;
hideTimer = 0;
hideFrames = 30;
scaling = 0;

startX = 20;
startY = 85;

scr_FontCreate();