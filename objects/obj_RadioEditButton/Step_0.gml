var _hover = scr_Hover(butX, butY, butWidth, butHeight);
var _click = _hover && mouse_check_button_pressed(mb_left);
var _hold = false;
var _release = !_hover or mouse_check_button_released(mb_left);

hovered = lerp(hovered, _hover, 0.15);
clicked = !_click;

if butSpr == noone {
	if obj_RadioSide.clickedObj != noone {
		if single {
			if _click && butScr != noone {
				didClick = true;
				script_execute(butScr);
				scr_PlaySound(snd_RadioClick);
			}

			if _release {
				didClick = false;
				holdTimer = holdFrames;
			}

			if canHold {
				_hold = _hover && mouse_check_button(mb_left);
			}

			if _hold && butScr != noone {
				if holdTimer > 0 {
					holdTimer--;
				} else {
					script_execute(butScr);
				}
			}
		} else {
			if obj_RadioSide.clickedObj != noone {
				ifOn = obj_RadioSide.clickedObj.antiA;
			}
	
			if _click && butScr != noone {
				didClick = true;
				script_execute(butScr);
				scr_PlaySound(snd_RadioClick);
			}
			
			if _release {
				didClick = false;
				holdTimer = holdFrames;
			}
		}
	}
} else {
	if single {
		if _click && butScr != noone {
			didClick = true;
			script_execute(butScr);
			scr_PlaySound(snd_RadioClick);
		}

		if _release {
			didClick = false;
			holdTimer = holdFrames;
		}

		if canHold {
			_hold = _hover && mouse_check_button(mb_left);
		}

		if _hold && butScr != noone {
			if holdTimer > 0 {
				holdTimer--;
			} else {
				script_execute(butScr);
			}
		}
	} else {
		if obj_RadioSide.clickedObj != noone {
			ifOn = obj_RadioSide.clickedObj.antiA;
		}
	
		if _click && butScr != noone {
			didClick = true;
			script_execute(butScr);
			scr_PlaySound(snd_RadioClick);
		}
			
		if _release {
			didClick = false;
			holdTimer = holdFrames;
		}
	}
}
