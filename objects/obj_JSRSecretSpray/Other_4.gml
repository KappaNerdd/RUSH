var _sprays = sprays[count];

sprite_index = _sprays[global.MIND];

if scr_SLevelCheck().jsrSecrets[count] {
	image_blend = merge_color(c_grey, _sprays[2], 0.5);
} else {
	image_blend = _sprays[2];
}