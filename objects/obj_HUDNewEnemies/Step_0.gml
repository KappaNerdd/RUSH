altEnemy = scr_Approach(altEnemy, global.EnemyCount, 0.1);

if altEnemy <= 0 {
	altEnemy = 0;
}

if global.EnemyCount <= 0 {
	global.EnemyCount = 0;
}

if global.MIND {
	rankFrames = image_index;
} else {
	if rankFrames < 60 {
		rankFrames += rankAnim;
	} else {
		rankFrames = 0;
	}
}

if rankCheck != global.RankEnemies {
	obj_SFXManager.funkinLocked = true;
	rankCheck = global.RankEnemies;
	rankScale = 1;
}

rankScale = lerp(rankScale, 0.5, 0.1);

if hiding != global.DisableHUD {
	hideTimer = hideFrames;
	hiding = global.DisableHUD;
}

if hideTimer > 0 {
	hideTimer--;
} else {
	if hiding {
		scaling = lerp(scaling, 0, 0.05);
	} else {
		scaling = lerp(scaling, 1, 0.05);
	}
}

eggmanX = startX + (100 * (-1 + scaling));
eggmanY = startY + (100 * (-1 + scaling));
textAngle = -5 + (480 * (-1 + scaling));