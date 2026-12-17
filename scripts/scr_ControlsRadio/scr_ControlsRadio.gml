function scr_CreateRadioControls() {
	camPanLeft = false;
	camPanLeftHold = false;
	
	camPanRight = false;
	camPanRightHold = false;
	
	camPanUp = false;
	camPanUpHold = false;
	
	camPanDown = false;
	camPanDownHold = false;
}

function scr_GetRadioControls() {
	camPanLeft = keyboard_check_pressed(ord("A")) or (gamepad_axis_value(global.Player1Con, gp_axisrh) < -global.ConDeadZone);
	camPanLeft = clamp(camPanLeft, 0, 1);
	camPanLeftHold = keyboard_check(ord("A")) or (gamepad_axis_value(global.Player1Con, gp_axisrh) < -global.ConDeadZone);
	camPanLeftHold = clamp(camPanLeftHold, 0, 1);
	
	camPanRight = keyboard_check_pressed(ord("D")) or (gamepad_axis_value(global.Player1Con, gp_axisrh) > global.ConDeadZone);
	camPanRight = clamp(camPanRight, 0, 1);
	camPanRightHold = keyboard_check(ord("D")) or (gamepad_axis_value(global.Player1Con, gp_axisrh) > global.ConDeadZone);
	camPanRightHold = clamp(camPanRightHold, 0, 1);
	
	camPanUp = keyboard_check_pressed(ord("W")) or (gamepad_axis_value(global.Player1Con, gp_axisrv) < -global.ConDeadZone);
	camPanUp = clamp(camPanUp, 0, 1);
	camPanUpHold = keyboard_check(ord("W")) or (gamepad_axis_value(global.Player1Con, gp_axisrv) < -global.ConDeadZone);
	camPanUpHold = clamp(camPanUpHold, 0, 1);
	
	camPanDown = keyboard_check_pressed(ord("S")) or (gamepad_axis_value(global.Player1Con, gp_axisrv) > global.ConDeadZone);
	camPanDown = clamp(camPanDown, 0, 1);
	camPanDownHold = keyboard_check(ord("S")) or (gamepad_axis_value(global.Player1Con, gp_axisrv) > global.ConDeadZone);
	camPanDownHold = clamp(camPanDownHold, 0, 1);
}