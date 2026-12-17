function scr_SetCamFollow(_following = noone) {
	with(obj_CameraParent) {
		if _following == noone {
			targetCutX = baseX;
			targetCutY = baseY;
			cutCamX = baseX;
			cutCamY = baseY;
		}
		
		following = _following;
	}
}

function scr_StopCamDir(_stop = "", _check = false) {
	switch(_stop) {
		case "h":
		case "H":
		case "hori":
		case "horizontal":
			with(obj_CameraParent) {
				camHori = !_check;
			}
		break;
		
		case "v":
		case "V":
		case "verti":
		case "vertical":
			with(obj_CameraParent) {
				camVerti = !_check;
			}
		break;
	}
}

function scr_StopCamMove(_resetTimer = 2, _timer = 10) {
	with(obj_CameraParent) {
		resetTimer = _resetTimer;
		inactiveTimer = _timer;
	}
}

function scr_ChangeCamZoom(_sizeMult = 1, _speed = 0.1, _bars = false) {
	with(obj_CameraParent) {
		ingameCamX = _sizeMult;
		ingameCamY = _sizeMult;
		barSpd = _speed;
		blackBars = _bars;
	}
}

function scr_CamFollowAngle(_follow = false) {
	with(obj_CameraParent) {
		followAngle = _follow;
	}
}

function scr_CutsceneCamMove(_x = 0, _y = 0, _ease = Easings.QUAD_IO, _effect = 0.1) {
	with(obj_CameraParent) {
		targetCutX = baseX + _x;
		targetCutY = baseY + _y;
		easeType = _ease;
		targetEffect = _effect;
	}
}

function scr_ScreenShake(_shakePower = 0.5, _shakeDuration = 10, _shakeHori = false, _shakeVerti = true) {
	with(obj_CameraParent) {
		if global.ScreenShake {
			shakeValue = _shakePower;
			shakeTimer = _shakeDuration;
			shakeHori = _shakeHori;
			shakeVerti = _shakeVerti;
		}
	}
}
	
function scr_MoveCam(_type = "", _num = 1) {
	switch(_type) {
		case "h":
		case "H":
		case "hori":
		case "horizontal":
			with(obj_CameraParent) {
				noCamX = _num;
			}
		break;
		
		case "v":
		case "V":
		case "verti":
		case "vertical":
			with(obj_CameraParent) {
				noCamY = _num;
			}
		break;
	}
}
	
function scr_GetCamPosX(_cam = 0) {
	return camera_get_view_x(view_camera[_cam]);
}

function scr_GetCamPosY(_cam = 0) {
	return camera_get_view_y(view_camera[_cam]);
}

function scr_GetCamObjPosX(_obj = global.DRPlayerID.x) {
	var _camX = camera_get_view_x(view_camera[0]);
	
	return _obj - _camX;
}

function scr_GetCamObjPosY(_obj = global.DRPlayerID.y) {
	var _camY = camera_get_view_y(view_camera[0]);
	
	return _obj - _camY;
}

	