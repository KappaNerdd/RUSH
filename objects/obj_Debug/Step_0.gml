if global.DEBUG {
	if keyboard_check_pressed(ord("1")) {
		if room != room_last {
			room_goto_next();
		}
	}

	if keyboard_check_pressed(ord("2")) {
		if room != room_first {
			room_goto_previous();
		}
	}
	
	if keyboard_check_pressed(ord("W")) {
		global.camZoom += 0.01;
	} else if keyboard_check_pressed(ord("S")) {
		global.camZoom -= 0.01;
	}
	
	if keyboard_check_pressed(ord("9")) {
		room_goto(rm_RadioKappa);
	}
	
	if keyboard_check_pressed(ord("Q")) {
		room_goto(rm_ResultsScreen);
	}
	
	if keyboard_check_pressed(ord("D")) {
		room_goto(rm_ActionStageTest);
	}
	
	if keyboard_check_pressed(ord("T")) {
		room_goto(rm_Saiyan);
	}
	
	if keyboard_check_pressed(vk_lalt) {
		room_goto(rm_HeadSpeedBossP2);
	}
	
	if keyboard_check_pressed(vk_ralt) {
		room_goto(rm_FreeplayNewer);
	}
	
	if keyboard_check_pressed(vk_rshift) {
		room_goto(rm_DRRoom);
	}
	
	if keyboard_check_pressed(ord("8")) {
		room_goto(rm_CharSelectNewer);
	}
	
	if keyboard_check_pressed(ord("3")) {
		game_restart();
	}
}

if keyboard_check_pressed(ord("7")) {
	global.DEBUG = !global.DEBUG;
}

if keyboard_check_pressed(ord("6")) {
	global.PermaHideHUD = !global.PermaHideHUD;
}

if keyboard_check_pressed(ord("5")) {
	if global.PlayerID != noone && instance_exists(global.PlayerID) {
		global.PlayerID.extraAlpha = !global.PlayerID.extraAlpha;
	}
	
	if global.PartnerID != noone && instance_exists(global.PartnerID) {
		global.PartnerID.extraAlpha = !global.PartnerID.extraAlpha;
	}
}