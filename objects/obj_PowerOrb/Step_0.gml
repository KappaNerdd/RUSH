image_blend = scr_AltRGB("player", "alt");

if active {
	homingAttackable = true;
	
	if global.SimplifyVFX {
		sprite_index = spr_PowerOrbSimple;
	} else {
		sprite_index = spr_PowerOrb;
	}
} else {
	homingAttackable = false;
	sprite_index = spr_PowerOrbInactive;
}

