if global.MIND {
	sprite_index = spr_CassetteC90Collected;
	image_blend = scr_AltRGB("player", "alt");
}

if scr_SLevelCheck().musicSecret {
	alive = false;
}