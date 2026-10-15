drawAngle = 0;
vel = 0;
yspd = 0;
boostEnergy = 100;
full_Speed = 0;
rushMode = false;
ground = true;
jumping = false;
visXScale = 1;
face_Left = false;

if room == rm_Eggman {
	global.MIND = true;
}

instance_change(global.PlayerSelection[global.PlayerChar].players.speedStage.main, true);
scr_SetCamFollow(global.PlayerID);
