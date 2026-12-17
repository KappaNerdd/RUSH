var _sprX = butX + butWidth;
var _sprY = butY + butHeight;
var _sprX2 = butX + butWidth / 2;
var _sprY2 = butY + butHeight / 2;
var _col = merge_color(c_dkgray, c_aqua, hovered * clicked);

if butSpr == noone {
	if single {
		if obj_RadioSide.clickedObj != noone {
			draw_rectangle_color(butX, butY, _sprX, _sprY, c_gray, c_dkgray, _col, _col, false);

			//Sprite
			if butSpr != noone {
				draw_sprite_ext(butSpr, 0, _sprX2, _sprY2, 1, 1, 0, c_white, 1);
			}
		
			//Text
			draw_set_valign(fa_middle);
			draw_set_halign(fa_center);
				draw_text_transformed_color(_sprX2, _sprY2, scr_LocalText(butText), 0.5, 0.5, 0, c_white, c_white, c_white, c_white, 1);
			draw_set_valign(fa_top);
			draw_set_halign(fa_left);
		}
	} else {
		if obj_RadioSide.clickedObj != noone {
			draw_rectangle_color(butX, butY, _sprX, _sprY, c_gray, c_dkgray, _col, _col, false);

			//Sprite
			if butSpr != noone {
				draw_sprite_ext(butSpr, 0, _sprX2, _sprY2, 1, 1, 0, c_white, 1);
			}
		
			//Text
			draw_set_valign(fa_middle);
			draw_set_halign(fa_center);
				if ifOn {
					draw_text_transformed_color(_sprX2, _sprY2, "x", 1, 1, 0, c_white, c_white, c_white, c_white, 1);
				}
			draw_set_valign(fa_top);
			draw_set_halign(fa_left);
		}
	}
} else {
	draw_rectangle_color(butX, butY, _sprX, _sprY, c_gray, c_dkgray, _col, _col, false);
		
	//Text
	draw_set_valign(fa_middle);
	draw_set_halign(fa_center);
		draw_text_transformed_color(_sprX2, _sprY2, scr_LocalText(butText), 0.5, 0.5, 0, c_white, c_white, c_white, c_white, 1);
	draw_set_valign(fa_top);
	draw_set_halign(fa_left);
}

