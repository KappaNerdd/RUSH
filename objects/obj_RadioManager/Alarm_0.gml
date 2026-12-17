//Others
scr_LoadRadioMetadata(scr_RadioVariable());

//Background
if !scr_FindRadioBGDataExt(scr_RadioVariable(), "", false) {
	for(var i = 0; i < array_length(bgProps); i++) {
		with(instance_create_depth(0, 0, 25 * (i + 1), obj_RadioBGProp)) {
			sprite_index = sprite_add(scr_FindSpecificCRadio(scr_RadioVariable()) + "/images/bg/" + other.bgProps[i], 0, false, false, 0, 0);
			sprite_set_offset(sprite_index, sprite_get_width(sprite_index) / 2, sprite_get_height(sprite_index) / 2);
			sprite_collision_mask(sprite_index, 0, bboxmode_fullimage, 0, 0, 0, 0, bboxkind_precise, 0);
			oName = other.bgProps[i];
			arrayCheck = i;
			startX = 240;
			startY = 120;
			
			array_push(other.bgDetails, scr_RadioAddBG(other.bgProps[i], 200 + (200 * i), 400, 1, 25 * i, 1, 1, 1, false));
		}
	}
} else {
	for(var i = 0; i < array_length(bgProps); i++) {
		with(instance_create_depth(200 + (200 * i), 400, 0, obj_RadioBGProp)) {
			sprite_index = sprite_add(scr_FindSpecificCRadio(scr_RadioVariable()) + "/images/bg/" + other.bgProps[i], 0, false, false, 0, 0);
			sprite_set_offset(sprite_index, sprite_get_width(sprite_index) / 2, sprite_get_height(sprite_index) / 2);
			sprite_collision_mask(sprite_index, 0, bboxmode_fullimage, 0, 0, 0, 0, bboxkind_precise, 0);
			oName = other.bgProps[i];
			arrayCheck = i;
			
			scr_FindRadioBGDataExt(scr_RadioVariable(), other.bgProps[i], true);
		}
	}
}

//Foreground
if !scr_FindRadioFGDataExt(scr_RadioVariable(), "", false) {
	for(var i = 0; i < array_length(fgProps); i++) {
		with(instance_create_depth(640, 480, -20 * (i + 1), obj_RadioFGProp)) {
			sprite_index = sprite_add(scr_FindSpecificCRadio(scr_RadioVariable()) + "/images/fg/" + other.fgProps[i], 0, false, false, 0, 0);
			sprite_set_offset(sprite_index, sprite_get_width(sprite_index) / 2, sprite_get_height(sprite_index) / 2);
			sprite_collision_mask(sprite_index, 0, bboxmode_fullimage, 0, 0, 0, 0, bboxkind_precise, 0);
			oName = other.fgProps[i];
			arrayCheck = i;
			startX = 240;
			startY = 120;
			
			array_push(other.fgDetails, scr_RadioAddFG(other.fgProps[i], 200 + (200 * i), 400, 1, -20 * i, 1, 1, 1, false));
		}
	}
} else {
	for(var i = 0; i < array_length(fgProps); i++) {
		with(instance_create_depth(200 + (200 * i), 400, -20 * (i + 1), obj_RadioFGProp)) {
			sprite_index = sprite_add(scr_FindSpecificCRadio(scr_RadioVariable()) + "/images/fg/" + other.fgProps[i], 0, false, false, 0, 0);
			sprite_set_offset(sprite_index, sprite_get_width(sprite_index) / 2, sprite_get_height(sprite_index) / 2);
			sprite_collision_mask(sprite_index, 0, bboxmode_fullimage, 0, 0, 0, 0, bboxkind_precise, 0);
			oName = other.fgProps[i];
			arrayCheck = i;
			
			scr_FindRadioFGDataExt(scr_RadioVariable(), other.fgProps[i], true);
		}
	}
}

/*for(var i = 0; i < array_length(fgProps); i++) {
	with(instance_create_depth(200 + (200 * i), 400, -5, obj_RadioFGProp)) {
		sprite_index = other.fgProps[i];
	}
}