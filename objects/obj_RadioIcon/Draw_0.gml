draw_enable_svg_aa(antiA);
	var _xScale = image_xscale * (lengthdir_x(10, iconAngle) / 10);
	var _sprWidth = sprite_get_width(sprite_index);

	draw_sprite_ext(sprite_index, image_index, x, y, _xScale, image_yscale, image_angle, image_blend, image_alpha);
	
	if hovered {
		if !selected {
			gpu_set_fog(true, c_black, 0, 1);
				draw_sprite_ext(sprite_index, image_index, x, y, _xScale, image_yscale, image_angle, image_blend, 0.5);
			gpu_set_fog(false, c_black, 0, 1);
		} else {
			gpu_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(sprite_index, image_index, x, y, _xScale, image_yscale, image_angle, image_blend, 0.5);
			gpu_set_fog(false, c_black, 0, 1);
		}
	}
	
	for(var i = -5; i < 5; i++) {
		draw_circle(x, y, (i + (_sprWidth / 1.5)) + (extraScale * 15), true);
	}
	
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
			draw_sprite_ext(sprite_index, image_index, x, y, _xScale, image_yscale, image_angle, image_blend, chosenAlpha);
		gpu_set_fog(false, c_black, 0, 1);
	}
draw_enable_svg_aa(false);

//draw_text(x, y, string(global.CustomRadios));