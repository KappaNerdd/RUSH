getCharacterControls();

if obj_RadioManager.editMode {
	if instance_exists(obj_RadioSide) && obj_RadioSide.editing {
		var _hover = scr_Hover(768 - 150, 0, 150, 432);
		
		if !_hover {
			event_user(1);
		}
	} else {
		event_user(1);
	}
} else {
	
}

