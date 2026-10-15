visible = !global.DisableHUD;

if !global.MIND {
	sprite_index = scr_GetCharTrinket();
} else {
	sprite_index = spr_HeadCollectable;
	image_blend = scr_AltRGB();
}

startX = lerp(startX, 25, 0.1);
startY = lerp(startY, 19, 0.1);

if startX <= 26.1 {
	instance_destroy();
}