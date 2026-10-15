if !global.MIND {
	sprite_index = scr_GetCharTrinket();
} else {
	sprite_index = spr_HeadCollectable;
	image_blend = scr_AltRGB();
}

image_speed = 0.25;

uncollectable = true;
uncollectableTimer = 60;

ringXSpeed = 0;
ringYSpeed = 0;
grav = 0.1;

kysTimer = 120;
dyingTimer = 120;

visibleTimer = 2;

terrainLayer = global.PlayerID.terrainLayer;