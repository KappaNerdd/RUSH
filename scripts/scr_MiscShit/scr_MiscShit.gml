function scr_GetCamPosX(_cam = 0) {
	return camera_get_view_x(view_camera[_cam]);
}

function scr_GetCamPosY(_cam = 0) {
	return camera_get_view_y(view_camera[_cam]);
}

function scr_GetCharCamX(_char = global.DRPlayerID) {
	var _camX = camera_get_view_x(view_camera[0]);
	var _playX = 0;

	if instance_exists(_char) {
		_playX = _char.x;
	}

	var _relX = _playX - _camX;
	
	return _relX;
}

function scr_GetCharCamY(_char = global.DRPlayerID) {
	var _camY = camera_get_view_y(view_camera[0]);
	var _playY = 0;

	if instance_exists(_char) {
		_playY = _char.y - 18;
	}

	var _relY = _playY - _camY;
	
	return _relY;
}

function scr_Approach(_current, _target, _amount) {
	if _current < _target {
		return min(_current + _amount, _target);
	} else {
		return max(_current - _amount, _target);
	}
}

function scr_DisableHUD(_disable = false) {
	global.DisableHUD = _disable;
}

function scr_ControllerRumble(_rumblePower = 0.1, _rumbleTimer = 10) {
	with(obj_ConRumbleSystem) {
		if global.ConRumble {
			rumblePower = _rumblePower;
			rumbleTimer = _rumbleTimer;
		}
	}
}

function scr_CharSensX(_num, _num2) {
	return angleCos * _num + angleSin * _num2;
}

function scr_CharSensY(_num, _num2) {
	return angleSin * _num + angleCos * _num2;
}
