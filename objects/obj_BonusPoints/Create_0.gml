if !global.MIND {
	sprite_index = scr_GetCharTrinket();
} else {
	sprite_index = spr_HeadCollectable;
	image_blend = scr_AltRGB();
}

altAlpha = 1;

sprX = 384;
sprY = 392;

sprYScale = 0;

kysTimer = 150;

bonusPoints = 0;
fullScore = 0;
createScore = 2;

soundWait = 2;
soundDone = false;

image_speed = 1 / 10;