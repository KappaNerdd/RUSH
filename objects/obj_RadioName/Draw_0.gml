var _extraText = scr_FindRadioMusName(scr_RadioVariable()) + " - " + scr_FindRadioMusCred(scr_RadioVariable());

if scr_GetMusic() {
	_extraText = scr_LocalText(global.JukeboxPlaylist[global.JukeBoxChoice].name) + " - " + scr_LocalText(global.JukeboxPlaylist[global.JukeBoxChoice].cred);
}

var _text = scr_LocalText("game_NP") + ": " + _extraText;
var _stringWidth = string_width(_text);

if nameX > -700 - _stringWidth * 2 {
	nameX -= 2;
} else {
	nameX = 700;
}

draw_self();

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

draw_set_valign(fa_center);
	draw_text_transformed_color(x + nameX, y, _text, 2, 2, 0, c_white, c_white, c_white, c_white, image_alpha);
draw_set_valign(fa_top);
	