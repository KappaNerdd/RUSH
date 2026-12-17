redTimeCol = merge_color(c_white, c_red, redTime);

if global.GameTime >= 540 && global.GameTime < 600 {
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
}

if !global.MIND {
	image_speed = global.countUp;
}

if global.countUp {
	global.GameTime += 1 / 60;
	
	if global.GameTime >= 600 {
		global.countUp = false;
		global.Health = 0;
		global.PHealth = 0;
		global.GameTime = 600;
	}
} else {
	if !global.MIND {
		image_speed = 0;
	}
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

clockX = startX - (100 * (-1 + scaling));
clockY = startY + (100 * (-1 + scaling));
textAngle = 5 - (460 * (-1 + scaling));