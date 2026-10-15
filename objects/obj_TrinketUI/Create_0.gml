if !global.MIND {
	sprite_index = scr_GetCharTrinket();
} else {
	sprite_index = spr_HeadCollectable;
	image_blend = scr_AltRGB();
}

depth = -8;
image_speed = 0.25;
x = -10000000;

visible = !global.DisableHUD;