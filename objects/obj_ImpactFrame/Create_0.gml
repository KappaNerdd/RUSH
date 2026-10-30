if global.SimplifyVFX {
	instance_destroy();
}

alarm_set(0, 2);
depth = obj_Player.depth + 1;
image_xscale = global.CamWidth / 2;
image_yscale = global.CamHeight / 2;