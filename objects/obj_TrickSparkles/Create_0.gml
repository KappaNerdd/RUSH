x = -100000;
depth = -10;

baseX = 0;
baseY = 0;

if !global.Particles or global.DisableHUD {
	instance_destroy();
}

if global.MIND {
	sprite_index = spr_GoalRingStarsHead;
}