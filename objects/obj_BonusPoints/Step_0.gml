var _add = 1;

if abs(fullScore) >= 10 && abs(fullScore) < 100 {
	_add = 10;
} else if abs(fullScore) >= 100 && abs(fullScore) < 1000 {
	_add = 50;
} else if abs(fullScore) >= 1000 && abs(fullScore) < 10000 {
	_add = 100;
} else if abs(fullScore) >= 10000 && abs(fullScore) < 100000 {
	_add = 1000;
} else if abs(fullScore) >= 100000 && abs(fullScore) < 1000000 {
	_add = 10000;
} else if abs(fullScore) >= 1000000 {
	_add = 50000;
}

if kysTimer <= 120 {
	if fullScore > 0 {
		fullScore -= _add;
		global.GameScore += _add;
		soundWait--;
		
		if soundWait <= 0 {
			obj_SFXManager.menuTap = true;
			soundWait = 2;
		}
	} else if fullScore < 0 {
		fullScore += _add;
		global.GameScore -= _add;
		soundWait--;
		
		if soundWait <= 0 {
			obj_SFXManager.menuTap = true;
			soundWait = 2;
		}
	} else {
		if !soundDone {
			soundDone = true;
			obj_SFXManager.funkinCheckpoint = true;
		}
		
		kysTimer--;
	}
}

if kysTimer > 90 {
	kysTimer--;
}

if kysTimer <= 0 {
	image_alpha -= 0.05;
	sprYScale += 0.05;
} else {
	sprYScale = lerp(sprYScale, 0.75, 0.2);
}

if image_alpha <= 0 {
	instance_destroy();
}
