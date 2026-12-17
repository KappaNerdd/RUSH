depth = obj_Player.depth - 1;
image_speed = random_range(1.5, 3);
scale = random_range(1, 2);

image_xscale = scale;
image_yscale = scale;

if global.MIND {
	sprite_index = spr_TrickSparkleHead;
}
