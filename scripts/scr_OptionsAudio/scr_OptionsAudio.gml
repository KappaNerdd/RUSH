function scr_AudioReset() {
	global.MASTER_VOL = 1;
	global.MUSIC_VOL = 1;
	global.SFX_VOL = 1;
	global.TEXT_VOL = 1;
	global.AMBIENCE_VOL = 1;
	global.UniquePauseTheme = false;
	global.Footstep = true;
}

function scr_AudioSave() {
	global.optionsData[0].master = global.MASTER_VOL;
	global.optionsData[0].music = global.MUSIC_VOL;
	global.optionsData[0].sfx = global.SFX_VOL;
	global.optionsData[0].txt = global.TEXT_VOL;
	global.optionsData[0].ambience = global.AMBIENCE_VOL;
	global.optionsData[0].uniquePause = global.UniquePauseTheme;
	global.optionsData[0].footStep = global.Footstep;
}

function scr_AudioLoad() {
	global.MASTER_VOL = global.optionsData[0].master;
	global.MUSIC_VOL = global.optionsData[0].music;
	global.SFX_VOL = global.optionsData[0].sfx;
	global.TEXT_VOL = global.optionsData[0].txt;
	global.AMBIENCE_VOL = global.optionsData[0].ambience;
	global.UniquePauseTheme = global.optionsData[0].uniquePause;
	global.Footstep = global.optionsData[0].footStep;
}

function scr_AudioMaster() {
	if global.MASTER_VOL > 0 {
		global.MASTER_VOL -= 0.1;
	} else {
		global.MASTER_VOL = 1;
	}
}

function scr_AudioMusic() {
	if global.MUSIC_VOL > 0 {
		global.MUSIC_VOL -= 0.1;
	} else {
		global.MUSIC_VOL = 1;
	}
}

function scr_AudioSFX() {
	if global.SFX_VOL > 0 {
		global.SFX_VOL -= 0.1;
	} else {
		global.SFX_VOL = 1;
	}
}

function scr_AudioText() {
	if global.TEXT_VOL > 0 {
		global.TEXT_VOL -= 0.1;
	} else {
		global.TEXT_VOL = 1;
	}
}

function scr_AudioAmbiance() {
	if global.AMBIENCE_VOL > 0 {
		global.AMBIENCE_VOL -= 0.1;
	} else {
		global.AMBIENCE_VOL = 1;
	}
}

function scr_AudioPause() {
	global.UniquePauseTheme = !global.UniquePauseTheme;
}

function scr_AudioFootsteps() {
	global.Footstep = !global.Footstep;
}
