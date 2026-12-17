//Finding the directories
function scr_FindRadios() {
	var _radPath = "radios";
	var _radDir = file_find_first(_radPath + "/*", fa_directory);
							
	if array_length(global.RadioStations) > 0 {
		array_delete(global.RadioStations, 0, array_length(global.RadioStations));
	}
								
	while (_radDir != "") {
		array_push(global.RadioStations, _radDir);
		_radDir = file_find_next();
	}
					
	file_find_close();
}

function scr_FindCustomRadios() {
	var _radPath = working_directory + "custom_radios";
	var _radDir = file_find_first(_radPath + "/*", fa_directory);
							
	if array_length(global.CustomRadios) > 0 {
		array_delete(global.CustomRadios, 0, array_length(global.CustomRadios));
	}
								
	while (_radDir != "") {
		array_push(global.CustomRadios, _radDir);
		_radDir = file_find_next();
	}
					
	file_find_close();
}

function scr_FindSpecificCRadio(_radio) {
	var _dir = "radios/" + _radio;
		
	if global.CustomRadioShow {
		_dir = working_directory + "custom_radios/" + _radio;
	}
		
	if directory_exists(_dir) {
		return _dir;
	}
}
	

//Finding necessary sprites
function scr_FindRadioChar(_radio) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/images";
	
	if file_exists(_dir + "/" + "char.png") {
		var _spr = sprite_add(_dir + "/" + "char.png", 0, false, false, 0, 0);
	
		sprite_set_offset(_spr, sprite_get_width(_spr) / 2, sprite_get_height(_spr) / 2);
		return _spr;
	} else {
		return spr_KappaIdle;
	}
}

function scr_FindRadioIcon(_radio) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/images";
	
	if file_exists(_dir + "/" + "icon.png") {
		var _spr = sprite_add(_dir + "/" + "icon.png", 0, false, false, 0, 0);
		
		sprite_set_offset(_spr, sprite_get_width(_spr) / 2, sprite_get_height(_spr) / 2);
		return _spr;
	} else {
		return spr_KappaIdle;
	}
}

function scr_FindRadioEmblem(_radio) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/images";
	
	if file_exists(_dir + "/" + "emblem.png") {
		var _spr = sprite_add(_dir + "/" + "emblem.png", 0, false, false, 0, 0);
		
		sprite_set_offset(_spr, sprite_get_width(_spr) / 2, sprite_get_height(_spr) / 2);
		return _spr;
	} else {
		return spr_KappaIdle;
	}
}
	

//Finding extra sprites
function scr_FindRadioBG(_radio) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/images/bg";
	var _radDir = file_find_first(_dir + "/*", fa_directory);
	var _bgArray = [];
								
	while (_radDir != "") {
		if string_ends_with(_radDir, ".png") {
			var _spr = sprite_add(_dir + "/" + _radDir, 0, false, false, 0, 0);
		
			sprite_set_offset(_spr, sprite_get_width(_spr) / 2, sprite_get_height(_spr) / 2);
			array_push(_bgArray, _spr);
		}
		
		_radDir = file_find_next();
	}
					
	file_find_close();
	return _bgArray;
}

function scr_FindRadioBGData(_radio) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/images/bg";
	var _radDir = file_find_first(_dir + "/*", fa_directory);
	var _bgArray = [];
								
	while (_radDir != "") {
		if string_ends_with(_radDir, ".png") {
			array_push(_bgArray, _radDir);
		}
		
		_radDir = file_find_next();
	}
					
	file_find_close();
	return _bgArray;
}

function scr_FindRadioBGDataExt(_radio, _png, _check) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/images/bg/" + _png;
	var _file = scr_FindSpecificCRadio(_radio) + "/data/bg_metadata.json";
	
	if !_check {
		if !file_exists(_file) {
			return false;
		} else {
			return true;
		}
	} else {
		var _buffer = buffer_load(_file);
		var _json = buffer_read(_buffer, buffer_string);
	
		buffer_delete(_buffer);
	
		var _loadArray = json_parse(_json);
	
		for(var i = 0; i < array_length(_loadArray[0]); i++) {
			var _fullArray = _loadArray[0][i];
			
			if _fullArray.sprName == _png {
				x = _fullArray.sprPos[0];
				y = _fullArray.sprPos[1];
				startX = _fullArray.sprPos[0];
				startY = _fullArray.sprPos[1];
				scrollSpd = _fullArray.scroll;
				depth = _fullArray.sprDepth;
				startXScale = _fullArray.sprScale[0];
				startYScale = _fullArray.sprScale[1];
				image_alpha = _fullArray.sprAlpha;
				antiA = _fullArray.pixels;
				
				if instance_exists(obj_RadioManager) {
					array_push(
						obj_RadioManager.bgDetails,
						scr_RadioAddBG(
							_fullArray.sprName,
							_fullArray.sprPos[0],
							_fullArray.sprPos[1],
							_fullArray.scroll,
							_fullArray.sprDepth,
							_fullArray.sprScale[0],
							_fullArray.sprScale[1],
							_fullArray.sprAlpha,
							_fullArray.pixels
						)
					);
				}
			}
		}
	}
}

function scr_FindRadioFG(_radio) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/images/fg";
	var _radDir = file_find_first(_dir + "/*", fa_directory);
	var _fgArray = [];
								
	while (_radDir != "") {
		if string_ends_with(_radDir, ".png") {
			var _spr = sprite_add(_dir + "/" + _radDir, 0, false, false, 0, 0);
		
			sprite_set_offset(_spr, sprite_get_width(_spr) / 2, sprite_get_height(_spr) / 2);
			array_push(_fgArray, _spr);
		}
		
		_radDir = file_find_next();
	}
					
	file_find_close();
	return _fgArray;
}
	
function scr_FindRadioFGData(_radio) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/images/fg";
	var _radDir = file_find_first(_dir + "/*", fa_directory);
	var _fgArray = [];
								
	while (_radDir != "") {
		if string_ends_with(_radDir, ".png") {
			array_push(_fgArray, _radDir);
		}
		
		_radDir = file_find_next();
	}
					
	file_find_close();
	return _fgArray;
}

function scr_FindRadioFGDataExt(_radio, _png, _check) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/images/fg/" + _png;
	var _file = scr_FindSpecificCRadio(_radio) + "/data/fg_metadata.json";
	
	if !_check {
		if !file_exists(_file) {
			return false;
		} else {
			return true;
		}
	} else {
		var _buffer = buffer_load(_file);
		var _json = buffer_read(_buffer, buffer_string);
	
		buffer_delete(_buffer);
	
		var _loadArray = json_parse(_json);
	
		for(var i = 0; i < array_length(_loadArray[0]); i++) {
			var _fullArray = _loadArray[0][i];
			
			if _fullArray.sprName == _png {
				x = _fullArray.sprPos[0];
				y = _fullArray.sprPos[1];
				startX = _fullArray.sprPos[0];
				startY = _fullArray.sprPos[1];
				scrollSpd = _fullArray.scroll;
				depth = _fullArray.sprDepth;
				startXScale = _fullArray.sprScale[0];
				startYScale = _fullArray.sprScale[1];
				image_alpha = _fullArray.sprAlpha;
				antiA = _fullArray.pixels;
				
				if instance_exists(obj_RadioManager) {
					array_push(
						obj_RadioManager.fgDetails,
						scr_RadioAddBG(
							_fullArray.sprName,
							_fullArray.sprPos[0],
							_fullArray.sprPos[1],
							_fullArray.scroll,
							_fullArray.sprDepth,
							_fullArray.sprScale[0],
							_fullArray.sprScale[1],
							_fullArray.sprAlpha,
							_fullArray.pixels
						)
					);
				}
			}
		}
	}
}


//Finding music
function scr_FindRadioMusIntro(_radio) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/music";
	
	if file_exists(_dir + "/" + "intro.ogg") {
		var _mus = audio_create_stream(_dir + "/" + "intro.ogg");

		return _mus;
	} else {
		return mus_Backstreet;
	}
}

function scr_FindRadioMusLoop(_radio) {
	var _dir = scr_FindSpecificCRadio(_radio) + "/music";
	
	if file_exists(_dir + "/" + "loop.ogg") {
		var _mus = audio_create_stream(_dir + "/" + "loop.ogg");

		return _mus;
	} else {
		return mus_Backstreet;
	}
}

function scr_FindRadioMusName(_radio) {
	var _file = scr_FindSpecificCRadio(_radio) + "/data/mus_metadata.json";
	
	if !file_exists(_file) {
		return "Unknown";
	} else {
		var _buffer = buffer_load(_file);
		var _json = buffer_read(_buffer, buffer_string);
	
		buffer_delete(_buffer);
	
		var _loadArray = json_parse(_json);
	
		return _loadArray[0].name;
	}
}

function scr_FindRadioMusCred(_radio) {
	var _file = scr_FindSpecificCRadio(_radio) + "/data/mus_metadata.json";
	
	if !file_exists(_file) {
		return "Noone";
	} else {
		var _buffer = buffer_load(_file);
		var _json = buffer_read(_buffer, buffer_string);
	
		buffer_delete(_buffer);
	
		var _loadArray = json_parse(_json);
	
		return _loadArray[0].cred;
	}
}

function scr_FindRadioMusBPM(_radio) {
	var _file = scr_FindSpecificCRadio(_radio) + "/data/mus_metadata.json";
	
	if !file_exists(_file) {
		return 90;
	} else {
		var _buffer = buffer_load(_file);
		var _json = buffer_read(_buffer, buffer_string);
	
		buffer_delete(_buffer);
	
		var _loadArray = json_parse(_json);
	
		return _loadArray[0].bpm;
	}
}

function scr_FindRadioMusWait(_radio) {
	var _file = scr_FindSpecificCRadio(_radio) + "/data/mus_metadata.json";
	
	if !file_exists(_file) {
		return 1.5;
	} else {
		var _buffer = buffer_load(_file);
		var _json = buffer_read(_buffer, buffer_string);
	
		buffer_delete(_buffer);
	
		var _loadArray = json_parse(_json);
	
		return _loadArray[0].introWaitSec;
	}
}