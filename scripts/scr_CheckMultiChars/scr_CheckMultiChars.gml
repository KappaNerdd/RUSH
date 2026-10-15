//Variable Checks
function scr_GetCharSel(_advanceCheck = true) {
	if _advanceCheck {
		if room != rm_CharSelectNew {
			if global.ExtraChar {
				return global.ExtraSelection;
			} else {
				return global.PlayerSelection;
			}
		} else {
			if !obj_CharSelectNew.partner {
				if global.ExtraChar {
					return global.ExtraSelection;
				} else {
					return global.PlayerSelection;
				}
			} else {
				if global.ExtraPart {
					return global.ExtraSelection;
				} else {
					return global.PlayerSelection;
				}
			}
		}
	} else {
		if global.ExtraChar {
			return global.ExtraSelection;
		} else {
			return global.PlayerSelection;
		}
	}
}

function scr_GetOtherChar(_char = "player") {
	switch(_char) {
		case "player":
		case "p1":
			if global.ExtraChar {
				return global.ExtraSelection;
			} else {
				return global.PlayerSelection;
			}
			
		case "partner":
		case "p2":
			if global.ExtraPart {
				return global.ExtraSelection;
			} else {
				return global.PlayerSelection;
			}
	}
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
function scr_GetCharMeter(_char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	return _base.hud.boost.meter;
}

//Character TENSION Emblems
function scr_GetCharEmblem(_char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	return _base.hud.boost.emblem;
}

function scr_GetCharEmblemRush(_char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	return _base.hud.boost.rushEmblem;
}

//Character TRINKET Icons (Usually the TENSION emblems, but it changes for MIND levels)
function scr_GetCharTrinket(_char = "player", _player = global.PlayerChar) {
	var _base = scr_GetOtherChar(_char)[_player];
	
	if !global.MIND {
		return _base.hud.boost.rushEmblem;
	} else {
		return spr_HeadCollectable;
	}
}