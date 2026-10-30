gpu_set_fog(true, image_blend, 0, 1);
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha * altAlpha);
gpu_set_fog(false, c_black, 0, 1);