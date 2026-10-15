if !global.MIND {
	sprite_index = scr_GetCharTrinket();
} else {
	sprite_index = spr_HeadCollectable;
	image_blend = scr_AltRGB();
}

image_speed = 0.25;
