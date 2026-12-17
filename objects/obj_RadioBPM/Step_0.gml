var _bpmThing = scr_FindRadioMusBPM(scr_RadioVariable());

if scr_GetMusic() {
	_bpmThing = global.JukeboxPlaylist[global.JukeBoxChoice].bpm;
}

hovered = false;

baseBPM = scr_Approach(baseBPM, round(_bpmThing), 5);

scr_BPMStep();

if !global.SimplifyVFX {	
	if scr_GetMainBeat() < scr_GetBeatProg() {
		extraScale = 0.25;
	}
}

extraScale = scr_Approach(extraScale, 0, 0.02);