if global.Particles {
	var _rainRandom = irandom(1);

	if _rainRandom == 0 {
		instance_create_depth(0, -100, -1000, obj_Rain);
	}
}