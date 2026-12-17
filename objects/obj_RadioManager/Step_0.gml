getCharacterControls();

if keyboard_check_pressed(vk_space) {
	scr_LoadRadioMetadata("Custom_Temp");
}

#region //Camera Shit
	var _camCheckX = 0;
	var _camCheckY = 0;
	
	if instance_exists(obj_RadioHand) {
		_camCheckX = obj_RadioHand.newCamX;
		_camCheckY = obj_RadioHand.newCamY;
	}
	
	if jump_Key && !editMode {
		camTestY = 960 + 640;
	}
	
	if scrollWait > 0 {
		scrollWait--;
	} else {
		camTestY = ease(camTestY, 960 + 640, 0.15, Easings.CUBE_IO);
	}
	
	camera_set_view_pos(view_camera[0], 1280 + _camCheckX, camTestY + _camCheckY);
#endregion

//Access Edit Mode
if action3_Key && !editMode && camTestY >= 960 + 635 {
	editMode = true;
	instance_create_depth(1280 * 1.5, 1600, -11, obj_RadioHand);
	instance_create_depth(-10000, -100, -10, obj_RadioSide);
}