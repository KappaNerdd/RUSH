//Character IDs
function scr_GetCharID(_char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	return _base.naming.charID;
}

function scr_GetCharPairID() {
	var _base = scr_GetOtherChar()[global.PlayerChar];
	var _base2 = scr_GetOtherChar("p2")[global.PartnerChar];
	
	return string(_base.naming.charID) + "_" + string(_base2.naming.charID);
}

//Intro Card Character Renders
function scr_GetCharIntro(_kind = "speed", _char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	if !global.MIND {
		switch(_kind) {
			case "speed": return _base.renders.introCard.speedStage;
			case "action": return _base.renders.introCard.actionStage;
		}
	} else {
		return _base.renders.introCard.mind;
	}
}

//Freeplay Menu Character Renders
function scr_GetCharFreeplay(_kind = "idle", _char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	if !global.MIND {
		switch(_kind) {
			case "cheer": return _base.renders.freeplay.cheer;
		
			default: return _base.renders.freeplay.idle;
		}
	} else {
		return _base.renders.freeplay.mind;
	}
}

//Character Select Character Renders
function scr_GetCharSelect(_kind = "normal", _char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	switch(_kind) {
		case "normal": return _base.renders.charSelect.list.idle;
		case "cheer": return _base.renders.freeplay.idle;
		case "cancel": return _base.renders.introCard.mind;
	}
}

//Character Select Duo Name
function scr_GetDuoName(_char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	var _chosen = _base.renders.charSelect.chosen;
	var _pairID = scr_GetCharPairID();

	if variable_struct_exists(_chosen, "pairs") {
		var _pairs = _chosen.pairs;

		if variable_struct_exists(_pairs, _pairID) {
			var _duo = variable_struct_get(_pairs, _pairID);
			
			if variable_struct_exists(_duo, "duo") {
				return variable_struct_get(_duo, "duo");
			}
		}
	}
	
	return "Nathin'";
}

//Character Select Chosen Renders
function scr_GetCharPairs(_char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	var _chosen = _base.renders.charSelect.chosen;
	var _pairID = scr_GetCharPairID();

	if variable_struct_exists(_chosen, "pairs") {
		var _pairs = _chosen.pairs;

		if variable_struct_exists(_pairs, _pairID) {
			var _duo = variable_struct_get(_pairs, _pairID);
			
			if variable_struct_exists(_duo, "piece") {
				return variable_struct_get(_duo, "piece");
			}
		}
	}
	
	return _base.renders.charSelect.chosen.base;
}

//Character Box Sprite
function scr_GetCharBox(_kind = "normal", _char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	return _base.ui.box;
}

//Character LIFE Icons
function scr_GetCharLife(_kind = "normal", _char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	var _life = _base.hud.life;
	
	switch(_kind) {
		case "normal": return _life.normal;
		case "cheer": return _life.cheer;
		case "hurt": return _life.hurt;
		case "low": return _life.low;
		case "rush_s": return _life.rush.start;
		case "rush_l": return _life.rush.loop;
		case "rush_e": return _life.rush.ending;
	}
}
	
//Character Boost Meters
function scr_GetCharMeter(_char = "player", _player = global.PlayerChar, _num = 0) {
	var _base = scr_GetOtherChar(_char)[_player];
	var _meter = _base.hud.boost;
	
	switch(floor(_num)) {
		case 0: case 1: return _meter.meter1[global.MIND];
		case 2: return _meter.meter2[global.MIND];
		case 3: return _meter.meter3[global.MIND];
		case 4: return _meter.meter4[global.MIND];
		case 5: return _meter.meter5[global.MIND];
	}
}

//Character TENSION Emblems
function scr_GetCharEmblem(_char = "player", _player = global.PlayerChar, _num = 0) {
	var _base = scr_GetOtherChar(_char)[_player];
	var _emblem = _base.hud.boost;
	
	switch(ceil(_num)) {
		case 0: case 1: return _emblem.emblem1[global.MIND];
		case 2: return _emblem.emblem2[global.MIND];
		case 3: return _emblem.emblem3[global.MIND];
		case 4: return _emblem.emblem4[global.MIND];
	}
}

function scr_GetCharEmblemRush(_char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	return _base.hud.boost.rushEmblem[global.MIND];
}

//Character TRINKET Icons (Usually the TENSION emblems, but it changes for MIND levels)
function scr_GetCharTrinket(_char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	return _base.hud.boost.rushEmblem[global.MIND];
}