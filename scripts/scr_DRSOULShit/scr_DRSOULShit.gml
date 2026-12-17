function scr_DRSOULVFX(_char = global.DRPlayerID, _spr = spr_DRSOULLoneSil) {
	var _relX = scr_GetCamObjPosX(_char.x);
	var _relY = scr_GetCamObjPosY(_char.y - 18);
	
	if !global.SimplifyVFX {
		with(instance_create_depth(-1000000, 0, -2, obj_DRSOULVFX)) {
			sprite_index = _spr;
			newX = _relX;
			newY = _relY;
			newScale = 0.25;
			changeShit = 0.1;
		}
	
		with(instance_create_depth(-1000000, 0, -2, obj_DRSOULVFX)) {
			sprite_index = _spr;
			newX = _relX;
			newY = _relY;
			newScale = 0.5;
			changeShit = 0.25;
		}
	
		with(instance_create_depth(-1000000, 0, -2, obj_DRSOULVFX)) {
			sprite_index = _spr;
			newX = _relX;
			newY = _relY;
			newScale = 1;
			changeShit = 0.5;
		}
	}
}