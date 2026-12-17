iconAngle += 0.5;

scr_BPMStep();
	
if !global.SimplifyVFX {	
	if scr_GetMainBeat() < scr_GetBeatProg() {
		extraScale = 1;
	}
}

extraScale = lerp(extraScale, 0, 0.1);

/*//Debug
if keyboard_check(vk_right) {
	startX -= 5;
}

if keyboard_check(vk_left) {
	startX += 5;
}

if keyboard_check(vk_up) {
	startY += 5;
}

if keyboard_check(vk_down) {
	startY -= 5;
}