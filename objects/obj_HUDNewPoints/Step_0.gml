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

altScore = lerp(altScore, global.GameScore, 0.2);

if altScore <= 0 {
	altScore = 0;
}

if global.GameScore <= 0 {
	global.GameScore = 0;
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

if rankCheck != global.RankScore {
	obj_SFXManager.funkinLocked = true;
	rankCheck = global.RankScore;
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

pointsX = startX + (100 * (-1 + scaling));
pointsY = startY + (100 * (-1 + scaling));
textAngle = -5 + (480 * (-1 + scaling));