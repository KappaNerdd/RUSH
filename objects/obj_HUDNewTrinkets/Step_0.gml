if !global.MIND {
	sprite_index = scr_GetCharTrinket();
}

altRings = scr_Approach(altRings, global.Rings, 0.25);

if altRings <= 0 {
	altRings = 0;
}

if global.Rings <= 0 {
	global.Rings = 0;
}

if global.Rings >= 9999 {
	global.Rings = 9999;
}

if global.MIND {
	if rankFrames < 3 {
		rankFrames += 1 / 12;
	} else {
		rankFrames = 0;
	}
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