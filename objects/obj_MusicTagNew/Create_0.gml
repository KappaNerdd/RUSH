x = -100000;

if !global.SongTag {
	instance_destroy();
}

moveX = -450;
moved = false;
movedTimer = 240;

songName = scr_GetMusic().name;
songCredits = scr_GetMusic().cred;
songLength = "";

depth = -30;

alarm_set(0, 1);