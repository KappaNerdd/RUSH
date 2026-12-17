function set_song_ingame(_song = noone, _fadeOutCurrentSong = 0, _fadeIn = 0, _pitch = 1, _pos = 0) {
	//_song = Set to any song (noone = Stop song/no song playing)
	//_fadeOutCurrentSong = Time (in frames) the current song (if playing) will take to fade out
	//_fadeIn = Time (in frames) the target song (if not "noone") will take to fade in
	//_pitch = Pitch of the track playing
	
	with(obj_MusicManager) {
		targetSongAsset = _song;
		endFadeOutTime = _fadeOutCurrentSong;
		startFadeInTime = _fadeIn;
		targetPitch = _pitch;
		targetPos = _pos;
	}
}

function scr_SetMusPos(_seconds = 0, _ignore = false) {
	if _ignore {
		audio_sound_set_track_position(obj_MusicManager.songInstance, _seconds);
	} else {
		if global.Jukebox == 0 {
			audio_sound_set_track_position(obj_MusicManager.songInstance, _seconds);
		}
	}
}

function scr_GetMusPos() {
	return audio_sound_get_track_position(obj_MusicManager.songInstance);
}

function scr_SetMusPitch(_pitch) {
	with(obj_MusicManager) {
		audio_sound_pitch(songInstance, _pitch);
	}
}

function scr_PauseMusic(_pause) {
	with(obj_MusicManager) {
		if _pause {
			audio_pause_sound(songInstance);
		} else {
			audio_resume_sound(songInstance);
		}
	}
}

function scr_GetMusic() {
	for(var i = 0; i < array_length(global.JukeboxPlaylist); i++) {
		if audio_is_playing(global.JukeboxPlaylist[i].mus) {
			return global.JukeboxPlaylist[i];
		}
	}
	
	return global.JukeboxPlaylist[0];
}

function scr_GetMusicPlaying() {
	if obj_MusicManager.songInstance != noone {
		return true;
	} else {
		return false;
	}
}

function scr_MusicTag() {
	if !instance_exists(obj_MusicTagNew) {
		instance_create_depth(x, y, depth, obj_MusicTagNew);
	} else {
		obj_MusicTagNew.moved = false;
		obj_MusicTagNew.movedTimer = 240;
		obj_MusicTagNew.songName = scr_GetMusic().name;
		obj_MusicTagNew.songCredits = scr_GetMusic().cred;
	}
}

