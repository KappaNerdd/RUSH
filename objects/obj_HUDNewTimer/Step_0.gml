if !global.MIND {
	image_speed = global.countUp;
}

if global.countUp {
	global.GameTime += 1 / 60;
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

if rankCheck != global.RankTime {
	obj_SFXManager.funkinLocked = true;
	rankCheck = global.RankTime;
	rankScale = 1;
}

rankScale = lerp(rankScale, 0.5, 0.1);