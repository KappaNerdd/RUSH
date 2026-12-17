function scr_VisualReset() {
	global.SimpleBackground = false;
	global.SimplifyVFX = false;
	global.Particles = true;
	global.ExtendCamera = true;
	global.ScreenShake = true;
	global.Outline = true;
	global.Squash = true;
}

function scr_VisualSave() {
	global.optionsData[1].simpBack = global.SimpleBackground;
	global.optionsData[1].simpVFX = global.SimplifyVFX;
	global.optionsData[1].part = global.Particles;
	global.optionsData[1].extCam = global.ExtendCamera;
	global.optionsData[1].screenShake = global.ScreenShake;
	global.optionsData[1].outline = global.Outline;
	global.optionsData[1].squash = global.Squash;
}

function scr_VisualLoad() {
	global.SimpleBackground = global.optionsData[1].simpBack;
	global.SimplifyVFX = global.optionsData[1].simpVFX;
	global.Particles = global.optionsData[1].part;
	global.ExtendCamera = global.optionsData[1].extCam;
	global.ScreenShake = global.optionsData[1].screenShake;
	global.Outline = global.optionsData[1].outline;
	global.Squash = global.optionsData[1].squash;
}

function scr_VisualSimpBack() {
	global.SimpleBackground = !global.SimpleBackground;
}

function scr_VisualSimpVFX() {
	global.SimplifyVFX = !global.SimplifyVFX;
}

function scr_VisualParticles() {
	global.Particles = !global.Particles;
}

function scr_VisualExtCam() {
	global.ExtendCamera = !global.ExtendCamera;
}

function scr_VisualShkCam() {
	global.ScreenShake = !global.ScreenShake;
}

function scr_VisualOutline() {
	global.Outline = !global.Outline;
}

function scr_VisualSquash() {
	global.Squash = !global.Squash;
}
