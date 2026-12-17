var _align = fa_right;
var _extraX = -74;

if startX > 640 {
	_align = fa_left;
	_extraX = 74;
}

draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, 0, c_white, image_alpha / 2);

if hovered {
	if !selected {
		gpu_set_fog(true, c_black, 0, 1);
			draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, 0.5);
		gpu_set_fog(false, c_black, 0, 1);
	} else {
		gpu_set_fog(true, c_white, 0, 1);
			draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, 0.5);
		gpu_set_fog(false, c_black, 0, 1);
	}
}

draw_sprite_ext(baseSpr, 0, x, y, 0.75 + (extraScale), 0.75 + (extraScale), 0, c_white, image_alpha);

draw_set_font(global.RadioFont);
draw_set_halign(_align);
draw_set_valign(fa_center);
	draw_text_ext_transformed_color(x + _extraX, y, "BPM\n" + string(baseBPM), 40, 500, 1, 1, 0, c_white, c_white, c_white, c_white, image_alpha);
draw_set_valign(fa_top);
draw_set_halign(fa_left)
draw_set_font(global.font_main);

if instance_exists(obj_RadioSide) && obj_RadioSide.clickedObj == id {
	if chosenObj {
		if chosenAlpha > 0 {
			chosenAlpha -= 0.005;
		} else {
			chosenObj = false;
		}
	} else {
		if chosenAlpha < 0.5 {
			chosenAlpha += 0.005;
		} else {
			chosenObj = true;
		}
	}
	
	gpu_set_fog(true, c_yellow, 0, 1);
		draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, chosenAlpha);
	gpu_set_fog(false, c_black, 0, 1);
}