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
	
function scr_GetAltChar(_check = "main") {
	switch(_check) {
		case "main":
			return global.PlayerSelection;
			
		case "extra":
		case "x":
			return global.ExtraSelection;
	}
}


//Find Char ID
function scr_CharID(_id, _check = "main") {
	if _check == "extra" or _check == "x" {
		for(var i = 1; i < array_length(scr_GetAltChar("x")); i++) {
			if scr_GetAltChar("x")[i].charID == _id {
				return i;
			}
		}
	} else {
		for(var i = 1; i < array_length(scr_GetAltChar()); i++) {
			if scr_GetAltChar()[i].charID == _id {
				return i;
			}
		}
	}

	return -1;
}

//Check if character is locked
function scr_CharLocked(_id, _check = "main") {
	var _char = scr_CharID(_id, _check);

	if is_struct(_char) {
		return _char.locked;
	}
}

