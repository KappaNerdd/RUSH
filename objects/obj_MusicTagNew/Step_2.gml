if global.MIND {
	sprite_index = spr_CassetteC90Collected;
} else {
	sprite_index = spr_CassetteC90;
}

if !moved {
	movedTimer--;
	
	if moveX <= -390 {
		if movedTimer <= 180 {
			moveX = lerp(moveX, 0, 0.15);
		}
	} else {
		moveX = lerp(moveX, 0, 0.1);
	}
	
	if movedTimer <= 0 {
		moved = true;
	}
} else {
	moveX = lerp(moveX, -450, 0.1);
	
	if moveX <= -449.5 {
		instance_destroy();
	}
}