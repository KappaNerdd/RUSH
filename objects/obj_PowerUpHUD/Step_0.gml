if hudTimer > 0 {
	hudTimer--;
} else {
	instance_destroy();
}

if !global.DisableHUD {
	if !global.SimplifyVFX {
		if hudTimer <= 60 {
			visible = !visible;
		} else {
			visible = true;
		}
	} else {
		visible = true;
	}
} else {
	visible = false;
}
