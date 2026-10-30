global.Rings = 0;

ringsX = 20;
ringsY = 60;

twinkX = 20;
twinkY = 5;

textAngle = -5;

altRings = 0;

image_speed = 0.25;

if global.MIND {
	sprite_index = spr_HeadCollectable;
}

rankFrames = irandom(60);
rankAnim = 1 / 4;

rankCheck = 0;

rankX = 128;
rankY = 16;
rankScale = 1;

tracker = obj_StageTrackerSpeed;

scr_FontCreate();