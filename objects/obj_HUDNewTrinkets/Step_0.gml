if global.MIND {
	sprite_index = scr_GetCharEmblem("player", global.PlayerChar, 4);
} else {
	sprite_index = scr_GetCharTrinket();
}

redTimeCol = merge_color(c_white, c_red, redTime);

if global.Rings >= 9999 {
	global.Rings = 9999;
}

if global.Rings <= 0 {
	global.Rings = 0;
	
	if !global.SimplifyVFX {
		if redTimer > 0 {
			redTimer--;
		} else {
			redTimer = redTimeFrames
			redTime = !redTime;
		}
	} else {
		redTime = true;
	}
} else {
	redTime = false;
}

altRings = scr_Approach(altRings, global.Rings, 0.25);

if altRings <= 0 {
	altRings = 0;
}

if altRings >= 9999 {
	altRings = 9999;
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

if rankCheck != global.RankRings {
	obj_SFXManager.funkinLocked = true;
	rankCheck = global.RankRings;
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

ringsX = startX + (100 * (-1 + scaling));
ringsY = startY + (100 * (-1 + scaling));
textAngle = -5 + (480 * (-1 + scaling));