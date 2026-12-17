if checkInst != noone && instance_exists(checkInst) {
	with(checkInst) {
		other.objName = oName;
		hovered = true;
		
		if other.mouseControl {
			cursor_sprite = spr_MCursorConfirm;
		} else {
			other.sprite_index = spr_MCursorConfirm;
		}
			
		if other.jump_Key or mouse_check_button_pressed(mb_left) {
			obj_RadioSide.clickedObj = id;
			selected = true;
			offX = startX - other.x;
			offY = startY - other.y;
			scr_PlaySound(snd_RadioClick);
		}
			
		if other.jump_Key_Held or mouse_check_button(mb_left) {
			if selected {
				startX = other.x + offX;
				startY = other.y + offY;
			}
		}
			
		if other.jump_Key_Released or mouse_check_button_released(mb_left) {
			selected = false;
			scr_PlaySound(snd_RadioUnClick);
		}
	}
} else {
	if jump_Key or mouse_check_button_pressed(mb_left) {
		obj_RadioSide.clickedObj = noone;
		scr_PlaySound(snd_RadioClick);
	}
	
	if jump_Key_Released or mouse_check_button_released(mb_left) {
		scr_PlaySound(snd_RadioUnClick);
	}
	
	objName = "fs_Empty";
	
	if mouseControl {
		cursor_sprite = spr_MCursorSarah;
	} else {
		sprite_index = spr_MCursorSarah;
	}
}