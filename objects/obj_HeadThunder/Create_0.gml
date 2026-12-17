randomize();

thunderComplete = false;
extraX = irandom(global.CamWidth);

image_yscale = 3;
depth = irandom_range(obj_HeadParallaxBack.depth - 1, obj_HeadParallaxBack.depth - 400);

thunderSprs = [
	[spr_Thunder1, snd_Thunder1],
	[spr_Thunder2, snd_Thunder2],
	[spr_Thunder3, snd_Thunder3]
]

alarm_set(0, 5);
global.ThunderOpacity = 0.75;

var _thunRandom = irandom(2);

sprite_index = thunderSprs[_thunRandom][0];
scr_PlaySound(thunderSprs[_thunRandom][1]);
