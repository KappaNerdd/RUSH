randomize();

xspd = random_range(-10, 10);
yspd = random_range(-5, -15);

horiFloatAmplitude = 1;
horiFloatSpeed = 1;
horiFloatingOffset = 0;

moveX = random_range(0, 640);
moveY = 440;

grav = random_range(0.05, 0.5);
scale = random_range(0.25, 1);
change = irandom_range(-grav * 2, grav * 2);

dieTimer = 90;

depth = irandom_range(0, -5);

image_xscale = scale;
image_yscale = scale;

image_speed = random_range(-2, 2);
image_index = random_range(0, 5);

var _colRandom = irandom(array_length(global.ColorBase) - 1);

image_blend = global.ColorBase[_colRandom][0];

if global.MIND {
	sprite_index = spr_ConfettiHead;
}