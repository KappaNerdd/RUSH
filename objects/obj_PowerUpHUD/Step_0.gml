if hudTimer > 0 {
	hudTimer--;
} else {
	instance_destroy();
}

if !global.SimplifyVFX {
	if hudTimer <= 60 {
		if !global.DisableHUD {
			visible = !visible;
		}
	}
}

