rankS_Time = 055;
rankA_Time = 120;
rankB_Time = 150;
rankC_Time = 190;
rankD_Time = 250;
rankF_Time = 300;

totalSeconds = 0;

instance_create_depth(x, y, depth, obj_NewHealthHUD);

if !global.FreeFall {
	global.PRank = true;
	global.StarterHealth = global.Health;

	global.TargetRM = 0;
	global.TargetX = 0;
	global.TargetY = 0;
	
	global.EnemyCountCheck = 0;
	
	if !global.LevelForced {
		with(instance_create_depth(-10000000, 0, 0, obj_SonicRushIntroCard)) {
			kysTimer = 240;
		}
	
		if instance_exists(obj_Player) {
			obj_Player.can_Move = false;
		}
	} else {
		with(instance_create_depth(-10000000, 0, 0, obj_SonicRushIntroCard)) {
			kysTimer = 240;
		}
	}

	if instance_exists(obj_InputRecorder) {
		obj_InputRecorder.index = 0;
		obj_InputRecorder.frame = 0;
	}
	
	if instance_exists(obj_GhostRecorder) {
		obj_GhostRecorder.ghostRecordFrames = 0;
	}

	if global.Jukebox == 0 {
		if !global.Girly {
			playTrack = global.speedStageData[global.S_StageSelected][global.SpeedSelected].musicTrack;
		} else {
			playTrack = global.speedStageData[global.S_StageSelected][global.SpeedSelected].musicTrackGirly;
		}
	
		set_song_ingame(playTrack);
	} else if global.Jukebox == 1 {
		set_song_ingame(global.JukeboxPlaylist[global.JukeBoxChoice][0]);
	} else {	
		set_song_ingame(global.CustTrack);
	}

	//scr_CreateSpeedHUD();
	instance_create_depth(x, y, depth, obj_CameraSpeed);
	scr_SetCamFollow(global.PlayerID);
}
