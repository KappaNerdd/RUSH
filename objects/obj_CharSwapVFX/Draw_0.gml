var _charX = 0;
var _charY = 0;

if trackChar != noone && instance_exists(trackChar) {
	_charX = trackChar.x - trackChar.angleSin * 16;
	_charY = floor(trackChar.y - trackChar.angleCos * 16);
}

draw_sprite_ext(sprite_index, image_index, _charX, _charY, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
draw_sprite_ext(sprite_index, image_index * 2, _charX, _charY, image_xscale * 2, image_yscale * 2, image_angle, image_blend, image_alpha / 2);
