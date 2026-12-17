if !global.SimplifyVFX {
	bgX -= 0.5;
	bgY -= 0.5;
}

if editMode && showBG {
	image_alpha = lerp(image_alpha, 1, 0.1);
} else {
	image_alpha = lerp(image_alpha, 0, 0.1);
}