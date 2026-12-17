display_set_gui_size(768, 432);

var _p1CharLength = array_length(global.PlayerSelection) - 1;
var _p1ExtraLength = array_length(global.ExtraSelection) - 1;
var _p2CharLength = array_length(global.PlayerSelection) - 1;
var _p2ExtraLength = array_length(global.ExtraSelection) - 1;
var _extraScale = (0.15 * extraScale);

#region //BG
	var _fullBGCol = make_colour_rgb(bgCol1, bgCol2, bgCol3);

	draw_sprite_ext(sprite_index, image_index, 0, 0, image_xscale, image_yscale, 0, merge_color(_fullBGCol, c_black, 0.5), 1);
	draw_sprite_ext(sprite_index, image_index, 0, 0, image_xscale, image_yscale, 0, c_white, confirmedOpacity * 1);
	
	draw_sprite_ext(spr_TextboxSonicRushWhite, image_index, 0, 0, 38.5, 22, 0, c_white, mainMenuAlpha);
#endregion

#region //Rush Boss Ball
	#region //P1
		var _charCheck = scr_GetOtherChar();
		var _charLength = _p1CharLength;
		var _iconCol = c_white;
			
		if global.ExtraChar {
			_charLength = _p1ExtraLength;
		}
	
		if _charCheck[global.SelectedPlayer].check.locked {
			_iconCol = c_black;
		} else {
			if global.SelectedPartner == global.SelectedPlayer && global.ExtraChar == global.ExtraPart && partnerDone {
				_iconCol = c_grey;
			}
		}
	
		for(var i = 1; i >= 0; i--) {
			var _col = global.fullRGB;
		
			if i == 1 {
				_col = c_white;
			}
			
			draw_sprite_ext(spr_CharSelectRushBall2, i, 384 - 250 - (5 * ballScale[1]), 100 - (5 * ballScale[0]), ballScale[0] + _extraScale, ballScale[0] + _extraScale, ballAngle[0], c_black, 1);
			draw_sprite_ext(spr_CharSelectRushBall2, i, 384 - 250, 100, ballScale[0] + _extraScale, ballScale[0] + _extraScale, ballAngle[0], _col, 1);
		}
	
		for(var b = 1; b < _charLength + 1; b++) {
			var _ballX = 384 - 250 + lengthdir_x((150 * (ballScale[0] / 1.5)), -25 + menuAngle[0] + (b) * (360 / _charLength));
			var _ballY = 100 + lengthdir_y((150 * (ballScale[0] / 1.5)), -25 + menuAngle[0] + (b) * (360 / _charLength));
			var _char = scr_GetOtherChar()[b];
			var _iconType = "normal";
			var _iconFrames = 0;
			var _col = c_white;
			var _alpha = 1;
			var _lockAnim = 0;
			var _iconScale = 1;
			
			if confirmedTimer <= 0 && !bothChars {
				_iconScale = 1 * iconScale[0];
			} else {
				if global.SelectedPlayer == b {
					_iconType = iconType[0];
					_iconFrames = iconFrames[0];
					_lockAnim = lockFrames[0];
					_iconScale = 1.5 * iconScale[0];
				}
			}
			
			if _char.check.locked {
				_col = c_black;
			} else {
				if global.SelectedPartner == b && global.ExtraChar == global.ExtraPart && partnerDone {
					_col = c_grey;
				}
			}
			
			if global.SelectedPlayer == b {
				draw_sprite_ext(scr_GetCharLife(_iconType, "player", b), _iconFrames, _ballX - (5 * iconScale[0]), _ballY - (5 * iconScale[0]), _iconScale + _extraScale, _iconScale + _extraScale, 0, c_black, _alpha);
			}
			
			draw_sprite_ext(scr_GetCharLife(_iconType, "player", b), _iconFrames, _ballX, _ballY, _iconScale + _extraScale, _iconScale + _extraScale, 0, _col, _alpha);
			
			if _char.check.locked && _char.check.playable {
				draw_sprite_ext(spr_FreeplayLock, _lockAnim, _ballX, _ballY, _iconScale + _extraScale, _iconScale + _extraScale, 0, c_white, 1);
			}
		}
	
		draw_sprite_ext(scr_GetOtherChar()[global.SelectedPlayer].ui.charSelectLogo, 0, 384 - 250, 100, iconScale[0] + _extraScale, iconScale[0] + _extraScale, iconAngle[0], _iconCol, 1);
	#endregion
	
	#region //P2
		var _partCheck = scr_GetOtherChar("p2");
		var _partLength = _p2CharLength;
		var _icon2Col = c_white;
			
		if global.ExtraPart {
			_partLength = _p2ExtraLength;
		}
	
		if _partCheck[global.SelectedPartner].check.locked {
			_icon2Col = c_black;
		} else {
			if global.SelectedPartner == global.SelectedPlayer && global.ExtraChar == global.ExtraPart && playerDone {
				_icon2Col = c_grey;
			}
		}
	
		for(var i = 1; i >= 0; i--) {
			var _col = global.fullRGB2;
		
			if i == 1 {
				_col = c_white;
			}
			
			draw_sprite_ext(spr_CharSelectRushBall2, i, 384 + 250 + (5 * ballScale[1]), 100 - (5 * ballScale[1]), ballScale[1] + _extraScale, ballScale[1] + _extraScale, -ballAngle[1], c_black, 1);
			draw_sprite_ext(spr_CharSelectRushBall2, i, 384 + 250, 100, ballScale[1] + _extraScale, ballScale[1] + _extraScale, -ballAngle[1], _col, 1);
		}
	
		for(var b = 1; b < _partLength + 1; b++) {
			var _ballX = 384 + 250 + lengthdir_x((150 * (ballScale[1] / 1.5)), -155 + menuAngle[1] + (b) * -(360 / _partLength));
			var _ballY = 100 + lengthdir_y((150 * (ballScale[1] / 1.5)), -155 + menuAngle[1] + (b) * -(360 / _partLength));
			var _char = scr_GetOtherChar("p2")[b];
			var _iconType = "normal";
			var _iconFrames = 0;
			var _col = c_white;
			var _alpha = 1;
			var _lockAnim = 0;
			var _iconScale = 1;
			
			if confirmedTimer <= 0 && !bothChars {
				_iconScale = 1 * iconScale[1];
			} else {
				if global.SelectedPartner == b {
					_iconType = iconType[1];
					_iconFrames = iconFrames[1];
					_lockAnim = lockFrames[1];
					_iconScale = 1.5 * iconScale[1];
				}
			}
			
			if _char.check.locked {
				_col = c_black;
			} else {
				if global.SelectedPlayer == b && global.ExtraChar == global.ExtraPart && playerDone {
					_col = c_grey;
				}
			}
			
			if global.SelectedPartner == b {
				draw_sprite_ext(scr_GetCharLife(_iconType, "p2", b), _iconFrames, _ballX + (5 * iconScale[1]), _ballY - (5 * iconScale[1]), _iconScale + _extraScale, _iconScale + _extraScale, 0, c_black, _alpha);
			}
			
			draw_sprite_ext(scr_GetCharLife(_iconType, "p2", b), _iconFrames, _ballX, _ballY, _iconScale + _extraScale, _iconScale + _extraScale, 0, _col, _alpha);
			
			if _char.check.locked && _char.check.playable {
				draw_sprite_ext(spr_FreeplayLock, _lockAnim, _ballX, _ballY, _iconScale + _extraScale, _iconScale + _extraScale, 0, c_white, 1);
			}
		}
	
		draw_sprite_ext(scr_GetOtherChar("p2")[global.SelectedPartner].ui.charSelectLogo, 0, 384 + 250, 100, iconScale[1] + _extraScale, iconScale[1] + _extraScale, iconAngle[1], _icon2Col, 1);
	#endregion
#endregion

#region //Characters
	//P1
	var _charType = "normal";
	
	if cancel[0] {
		_charType = "cancel";
	} else {
		if playerDone {
			_charType = "cheer";
		}
	}
	
	if moveTimer[0] == 1 {
		prevCol[0] = _iconCol;
	}
	
	if !scr_GetOtherChar()[global.SelectedPlayer].check.locked {
		draw_sprite_ext(scr_GetOtherChar()[global.SelectedPlayer].ui.charLogo, 0, 384, 432 - 130, (extraScale / 4) + iconScale[0] / 1.5, (extraScale / 4) + iconScale[0] / 1.5, -iconAngle[0], c_white, 1);
	}
	
	draw_sprite_ext(scr_GetCharSelect(_charType, "player", prevChar[0]), 0, 134 + prevPosX[0], 432 + (3 * extraScale), 0.5, 0.5, 0, prevCol[0], 1);
	draw_sprite_ext(scr_GetCharSelect(_charType), 0, 134 + charPosX[0], 432 + (3 * extraScale), 0.5, 0.5, 0, _iconCol, 1);
	
	//P2
	var _partType = "normal";
	
	if cancel[1] {
		_partType = "cancel";
	} else {
		if partnerDone {
			_partType = "cheer";
		}
	}
	
	if moveTimer[1] == 1 {
		prevCol[1] = _icon2Col;
	}
	
	if !scr_GetOtherChar("p2")[global.SelectedPartner].check.locked {
		draw_sprite_ext(scr_GetOtherChar("p2")[global.SelectedPartner].ui.charLogo, 0, 384, 432 - 80, (extraScale / 4) + iconScale[1] / 1.5, (extraScale / 4) + iconScale[1] / 1.5, -iconAngle[1], c_white, 1);
	}
	
	draw_sprite_ext(scr_GetCharSelect(_partType, "p2", prevChar[1]), 0, 634 + prevPosX[1], 432 + (3 * extraScale), 0.5, 0.5, 0, prevCol[1], 1);
	draw_sprite_ext(scr_GetCharSelect(_partType, "p2", global.SelectedPartner), 0, 634 + charPosX[1], 432 + (3 * extraScale), 0.5, 0.5, 0, _icon2Col, 1);
#endregion

#region //Sonic Rush Spikes & Box
	draw_sprite_ext(spr_SonicRushSpikesNorm, srSpikesFrames, 768, srSpikesX + 6, 1, 25, -90, c_black, 1);
	draw_sprite_ext(spr_SonicRushSpikesNorm, srSpikesFrames, 768, srSpikesX, 1, 25, -90, global.fullRGB, 1);
	
	draw_sprite_ext(spr_SonicRushSpikesNorm, 20 - srSpikesFrames, 768, 432 - 6 - srSpikesX, -1, 25, -90, c_black, 1);
	draw_sprite_ext(spr_SonicRushSpikesNorm, 20 - srSpikesFrames, 768, 432 - srSpikesX, -1, 25, -90, global.fullRGB2, 1);
	
	var _defaultBox = spr_TextboxHead;
	var _defaultName = "????????";

	for(var i = 0; i < 2; i++) {
		var _char = scr_GetOtherChar()[global.SelectedPlayer];
		var _baseX = -10 + srSpikesX;
		var _baseY = 275 + srSpikesX;
		var _extraY = charNameY - 432;
		var _extraShit = 0; //I'm losin' my mind, man. It's like, 7 in the mornin'.
		var _otherShit = 0; //This shit STILL isn't fixed! I'm back 2 weeks later! I HATE THIS!
		var _angle = -45;
		var _mult = 1;
		var _altMult = 0;
			
		if i == 1 {
			_char = scr_GetOtherChar("p2")[global.SelectedPartner];
			_baseX = 768 + 40 - 31 - srSpikesX;
			_angle = 225;
			_extraY = -charNameY + 216;
			_mult = -1;
			_altMult = 1;
			_extraShit = -216;
			_otherShit = 25;
		}
		
		var _box = _char.ui.box;
		var _name = _char.naming.full;
		
		if _char.check.locked {
			_box = _defaultBox;
			_name = _defaultName;
		}
		
		draw_sprite_ext(_box, boxFrames[i], _baseX - (3 * _mult), _baseY + 3, 10, _mult, _angle, c_black, 1);
		draw_sprite_ext(_box, boxFrames[i], _baseX, _baseY, 10, _mult, _angle, c_white, 1);
		
		for(var n = 0; n < 3; n++) {
			var _gap = 216 * _mult;
			
			draw_set_valign(fa_center);
				draw_text_transformed_color(_baseX + _extraY + ((_gap * _mult) * n) + _extraShit, _baseY + charNameY - 407 + (_gap * n) - _extraShit + (216 * _altMult), scr_LocalText(_name), _mult, _mult, _angle, c_white, c_white, c_white, c_white, 1);
			draw_set_valign(fa_left);	
		}
	}
#endregion

#region //Duo Characters
	draw_sprite_ext(spr_Pixel, 0, 0, 0, 384, 216, 0, c_black, confirmedBack / 2);
	
	if confirmedChars {
		draw_set_halign(fa_middle);
			gpu_set_fog(true, merge_color(global.fullRGB2, c_black, 0), 0, 1);
				draw_text_transformed_color(384, 25, scr_LocalText(scr_GetDuoName()), 2, 2, 0, c_white, c_white, global.fullRGB, global.fullRGB, confirmedBack);
			gpu_set_fog(false, c_black, 0, 1);
				
			draw_text_transformed_color(384, 20, scr_LocalText(scr_GetDuoName()), 2, 2, 0, c_white, c_white, global.fullRGB, global.fullRGB, confirmedBack);
		draw_set_halign(fa_left);
	}
	
	if !confirmedChars {
		if confirmX[0] >= -100 {
			confirmedChars = true;
			confirmedOpacity = 1;
			obj_SFXManager.omegaConfirm = true;
		}
		
		for(var i = 0; i < 2; i++) {
			var _char = "player";
			var _player = global.PlayerChar;
			
			if i == 1 {
				_char = "p2";
				_player = global.PartnerChar;
			}
			
			draw_sprite_ext(scr_GetCharFreeplay("idle", _char, _player), 0, 384 + confirmX[i], 216, 0.5, 0.5, 0, c_white, 1);
		}
	} else {
		draw_sprite_ext(scr_GetCharPairs(), 0, 384, 156 - confirmX[0], 0.5, 0.5, 0, c_white, 1);
	}
	
	if !global.SimplifyVFX && confirmedChars {
		draw_sprite_ext(spr_Pixel, 0, 0, 0, 384, 216, 0, c_white, confirmedOpacity);
	}
#endregion
