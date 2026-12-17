var _extraXScale = image_xscale + extraScale;
var _extraYScale = image_yscale + extraScale;

draw_enable_svg_aa(antiA);
	draw_sprite_ext(sprite_index, image_index, x, y, _extraXScale, _extraYScale, image_angle, image_blend, image_alpha);
	
	if hovered {
		if !selected {
			gpu_set_fog(true, c_black, 0, 1);
				draw_sprite_ext(sprite_index, image_index, x, y, _extraXScale, _extraYScale, image_angle, image_blend, 0.5);
			gpu_set_fog(false, c_black, 0, 1);
		} else {
			gpu_set_fog(true, c_white, 0, 1);
				draw_sprite_ext(sprite_index, image_index, x, y, _extraXScale, _extraYScale, image_angle, image_blend, 0.5);
			gpu_set_fog(false, c_black, 0, 1);
		}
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
			draw_sprite_ext(sprite_index, image_index, x, y, _extraXScale, _extraYScale, image_angle, image_blend, chosenAlpha);
		gpu_set_fog(false, c_black, 0, 1);
	}
draw_enable_svg_aa(false);

//draw_text(x, y, string(global.CustomRadios));