if p1Timer > 0 {
	p1Timer--;
} else {
	p1Timer = 0;
	
	if textAlphaP1 > 0 {
		textAlphaP1 -= 0.01;
	}
}

if p2Timer > 0 {
	p2Timer--;
} else {
	p2Timer = 0;
	
	if textAlphaP2 > 0 {
		textAlphaP2 -= 0.01;
	}
}

if global.ControllerOnly {
	if !gamepad_is_connected(global.Player1Con) {
		if !instance_exists(obj_ControllerDC) {
			instance_create_depth(x, y, depth, obj_ControllerDC);
		}
	}
}

if rumbleTimer > 0 {
	rumbleTimer--;
} else {
	rumblePower = lerp(rumblePower, 0, 0.1);
}

gamepad_set_vibration(global.Player1Con, rumblePower, rumblePower);
