/*if keyboard_check_pressed(ord("Q")) {		
	save_game(0);
}

if keyboard_check_pressed(ord("3")) {
	save_game(1);
}

if keyboard_check_pressed(ord("4")) {
	save_game(2);
}

if keyboard_check_pressed(ord("5")) {
	save_game(3);
}
	
if keyboard_check_pressed(ord("8")) {
	load_game(1);
}

if keyboard_check_pressed(ord("9")) {
	load_game(2);
}

if keyboard_check_pressed(ord("0")) {
	load_game(3);
}*/

if keyboard_check_pressed(ord("Q")) {		
	scr_SaveGame(0);
}

if keyboard_check_pressed(ord("E")) {		
	scr_LoadGame(0);
}

//Check if HUD is active
global.DisableHUD =
	global.PermaHideHUD
	or instance_exists(obj_RoomTransParent);

//Screenshot Function
if keyboard_check_pressed(vk_f3) {
	instance_create_depth(x, y, depth, obj_CameraFlash);
	obj_SFXManager.funkinScreenshot = true;
	screen_save(working_directory + "screenshots/Screen_Save" + string(global.saveFile) + "_" + string(global.PlayerName) + "_M" + string(current_month) + "_D" + string(current_day) + "_Y" + string(current_year) + "_H" + string(current_hour) + "_MI" + string(current_minute) + "_S" + string(current_second) + ".png");
}

//Global Timer
global.PlayerTime += 1 / 60;

//Health
if global.Health >= global.MaxHealth {
	global.Health = global.MaxHealth;
}

if global.Health <= 0 {
	global.Health = 0;
}

if global.PHealth >= global.PMaxHealth {
	global.PHealth = global.PMaxHealth;
}

if global.PHealth <= 0 {
	global.PHealth = 0;
}

/*//Puttin' this here instead of makin' a separate object.
if global.Death {
	if !global.Freeplay {
		if global.PlayerExtraLives > 0 {
			if global.DeathCountdown > 0 {
				global.DeathCountdown--;
			} else {
				if !instance_exists(obj_DeathCharMessages) {
					instance_create_depth(x, y, depth, obj_DeathCharMessages);
				}
			}
		} else {
			if global.GameOverCountdown > 0 {
				global.GameOverCountdown--;
			}
		}
	} else {
		if global.DeathCountdown > 0 {
			global.DeathCountdown--;
		} else {
			if !instance_exists(obj_DeathCharMessages) {
				instance_create_depth(x, y, depth, obj_DeathCharMessages);
			}
		}
	}
} else {
	global.DeathCountdown = 60;
	global.GameOverCountdown = 120;
}

//If you DON'T have extra lives
if global.GameOverCountdown <= 0 && !instance_exists(obj_GameOverTrans) && !instance_exists(obj_NewPauseMenu) {
	instance_create_depth(x, y, depth, obj_GameOverTrans);
}