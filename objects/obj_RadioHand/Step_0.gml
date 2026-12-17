getCharacterControls();
scr_GetRadioControls();

if left_Key or right_Key or up_Key or down_Key {
	if moveTimer > 0 {
		moveTimer--;
		
		if moveTimer == moveFrames - 1 {
			xspd = (right_Key - left_Key) * 1;
			yspd = (down_Key - up_Key) * 1;
		}
	} else {
		xspd = (right_Key - left_Key) * 5;
		yspd = (down_Key - up_Key) * 5;
	}
} else {
	moveTimer = moveFrames;
	xspd = 0;
	yspd = 0;
}

var _camL = scr_GetCamPosX();
var _camT = scr_GetCamPosY();
var _camR = _camL + camera_get_view_width(view_camera[0]);
var _camB = _camT + camera_get_view_height(view_camera[0]);
var _camW = camera_get_view_width(view_camera[0]);
var _camH = camera_get_view_height(view_camera[0]);

var _offL = x - bbox_left;
var _offR = bbox_right - x;
var _offT = y - bbox_top;
var _offB = bbox_bottom - y;

x += xspd;
y += yspd;

x = clamp(x, _camL + _offL, _camR - _offR);
y = clamp(y, _camT + _offT, _camB - _offB);

if obj_RadioManager.editMode {
	if instance_exists(obj_RadioSide) && obj_RadioSide.editing {
		var _hover = scr_Hover(768 - 150, 0, 150, 432);
		
		if !_hover {
			event_user(0);
		}
	} else {
		event_user(0);
	}
} else {
	
}

#region //Scrolling & Scale
	image_xscale = 2 * scrollMult;
	image_yscale = 2 * scrollMult;

	if mouse_wheel_down() or action2_Key_Held {
		if scrollMult < 2 {
			scrollMult += 0.05;
		}
	}
	
	if mouse_wheel_up() or action4_Key_Held {
		if scrollMult > 0.25 {
			scrollMult -= 0.05;
		}
	}
	
	camera_set_view_size(view_camera[0], 1280 * scrollMult, 960 * scrollMult);
#endregion

#region //Panning
	var _spd = 0;
	
	if camPanRightHold or camPanLeftHold or camPanUpHold or camPanDownHold {
		if camTimer > 0 { 
			camTimer--;
			
			if camTimer == camFrames - 1 {
				_spd = 1;
			}
		} else {
			_spd = 5;
		}
	} else {
		camTimer = camFrames;
	}
	
	camXSpd = (camPanRightHold - camPanLeftHold) * _spd;
	camYSpd = (camPanDownHold - camPanUpHold) * _spd;
	
	newCamX += camXSpd;
	newCamY += camYSpd;
#endregion
	
if (left_Key or right_Key or down_Key or up_Key
or jump_Key or action_Key or action1_Key or action2_Key) && mouseControl {
	mouseControl = false;
	cursor_sprite = -1;
}

if (mouse_x != mouseXPrev or mouse_y != mouseYPrev) && !mouseControl {
	mouseControl = true;
}

if mouseControl {
	x = mouse_x;
	mouseXPrev = mouse_x;
	y = mouse_y;
	mouseYPrev = mouse_y;
}