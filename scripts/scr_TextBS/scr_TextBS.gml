function scr_TextBull(_text = "", _width = 100) {
	if string_width(_text) <= _width {
        return _text;
	}

    var _len = string_length(_text);
    var _result = "";

    for (var i = 1; i <= _len; i++) {
        var _test = string_copy(_text, 1, i) + "...";
		
        if string_width(_test) > _width {
            return _result + "...";
        }
		
        _result = string_copy(_text, 1, i);
    }

    return _result;
}

function scr_FontCreate(_animSpeed = 1 / 12, _frameLimit = 2) {
	fontFrames = 0;
	fontAnim = _animSpeed;
	fontChoice = 0;
	fontLimit = _frameLimit;
}

function scr_FontAnim(_otherVar = noone, _fonts = [global.EnemyComboFontHead, global.EnemyComboFontHead2, global.EnemyComboFontHead3]) {
	if _otherVar == noone {
		if fontFrames < 1 {
			fontFrames += fontAnim;
		} else {
			fontFrames = 0;
		
			if fontChoice < fontLimit {
				fontChoice++;
			} else {
				fontChoice = 0;
			}
		}
	
		return _fonts[fontChoice];
	} else {
		return _fonts[_otherVar];
	}
}