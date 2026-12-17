scr_BPMStep();
	
if !global.SimplifyVFX {	
	if scr_GetMainBeat() < scr_GetBeatProg() {
		extraScale = 0.05;
	}
}

extraScale = lerp(extraScale, 0, 0.05);
