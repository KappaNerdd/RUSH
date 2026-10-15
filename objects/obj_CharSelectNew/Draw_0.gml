display_set_gui_size(768, 432);

var _camX = 0;
var _camY = 0;

var _charChecking = global.PlayerSelection;
var _charChecking1 = global.PlayerSelection;
var _charChecking2 = global.PlayerSelection;
var _costumeLength = global.CostumeNum;
var _playerSel = global.SelectedPlayer;
var _playerCost = global.SelectedCostume;

if !partner {
	if global.ExtraPart {
		_charChecking2 = global.ExtraSelection;
	}
	
	if global.ExtraChar {
		_charChecking = global.ExtraSelection;
		_charChecking1 = global.ExtraSelection;
		_costumeLength = global.ExtraCostNum;
	}
} else {
	if global.ExtraChar {
		_charChecking1 = global.ExtraSelection;
	}
	
	if global.ExtraPart {
		_charChecking = global.ExtraSelection;
		_charChecking2 = global.ExtraSelection;
		_costumeLength = global.ExtraCostNum;
	}
	
	_playerSel = global.SelectedPartner;
	_playerCost = global.SelectedCostume;
}

#region //BG	
	draw_sprite_ext(sprite_index, image_index, _camX, _camY, image_xscale, image_yscale, 0, global.fullRGB, image_alpha);
	draw_sprite_ext(sprite_index, image_index, _camX, _camY, image_xscale, image_yscale, 0, c_white, confirmedOpacity * image_alpha);
	
	draw_sprite_ext(spr_TextboxSonicRushWhite, image_index, 0, 0, 38.5, 22, 0, c_white, mainMenuAlpha);
#endregion
	
#region //UI
	#region //Box & Name
		var _charSel = _charChecking[_playerSel];
		var _charName = _charSel.naming.full;
		var _charBox = _charSel.ui.box;
		var _charBoxAnim = sprite_get_number(_charBox);
		var _col = c_white;
		
		if _charSel.check.locked {
			_charName = "?????";
		} else {
			_charName = _charSel.naming.full;
		}
		
		if charBoxFrames < _charBoxAnim && !global.SimplifyVFX {
			charBoxFrames += 1 / 6;
		} else {
			charBoxFrames = 0;
		}
		
		draw_sprite_ext(_charBox, charBoxFrames, _camX - 10, _camY + charBoxY, 25, 1, 0, c_grey, 1);
		draw_sprite_ext(spr_TextboxTrans, 0, _camX - 10, _camY + charBoxY, 25, 1, 0, c_white, 1);
		
		draw_set_halign(fa_right);
			draw_text_transformed_color(_camX + charNameX, _camY + charBoxY + 4, scr_LocalText(_charName), 1, 1, 0, _col, _col, _col, _col, 1);
			draw_text_transformed_color(_camX + charNameX + charNameXRepeat / 2, _camY + charBoxY + 4, scr_LocalText(_charName), 1, 1, 0, _col, _col, _col, _col, 1);
			draw_text_transformed_color(_camX + charNameX + charNameXRepeat, _camY + charBoxY + 4, scr_LocalText(_charName), 1, 1, 0, _col, _col, _col, _col, 1);
			draw_text_transformed_color(_camX + charNameX + charNameXRepeat * 1.5, _camY + charBoxY + 4, scr_LocalText(_charName), 1, 1, 0, _col, _col, _col, _col, 1);
			draw_text_transformed_color(_camX + charNameX + charNameXRepeat * 2, _camY + charBoxY + 4, scr_LocalText(_charName), 1, 1, 0, _col, _col, _col, _col, 1);
		draw_set_halign(fa_left);
	#endregion

	#region //Rush Ball Back
		var _x = 200;
		var _iconCol = c_white;
	
		draw_sprite_ext(spr_CharSelectRushBallWhite, 0, _camX + _x, _camY + 210, ballScale + (iconScale / 2), ballScale + (iconScale / 2), ballAngle, c_white, 1);
		draw_sprite_ext(spr_CharSelectRushBall2, 0, _camX + _x, _camY + 210, ballScale + (iconScale / 2), ballScale + (iconScale / 2), ballAngle, global.fullRGB, 1);
		draw_sprite_ext(spr_CharSelectRushBall2, 1, _camX + _x, _camY + 210, otherBallScale + (iconScale / 1.5), otherBallScale + (iconScale / 1.5), -ballAngle, c_white, 1);
		draw_sprite_ext(spr_CharSelectRushBall2, 1, _camX + _x, _camY + 210, otherBallScale + (iconScale / 1.5), otherBallScale + (iconScale / 1.5), -ballAngle, c_white, confirmedOpacity);
		
		if !partner {
			if _charSel.check.locked {
				_iconCol = c_black;
			}
		} else {
			if _charSel.check.locked {
				_iconCol = c_black;
			}
			
			if global.SelectedPartner == global.PlayerChar && global.ExtraPart == global.ExtraChar {
				_iconCol = c_dkgrey;
			}
		}
		
		draw_sprite_ext(_charChecking[_playerSel].ui.charSelectLogo, 0, _camX + _x, _camY + 210, ballScale + iconScale, ballScale + iconScale, iconAngle, _iconCol, 1);
	#endregion
	
	#region //Characters
		for(var i = 0; i < array_length(_charChecking); i++) {
			var _char = _charChecking[i];
			var _actChar = _char.renders.charSelect.list.idle;
			var _gap = 700;
			var _col = c_white;
			
			if _char.check.locked or _charChecking[_playerSel].costume[_playerCost].locked {
				_col = c_black;
			}
			
			if partner {
				if global.ExtraPart == global.ExtraChar && global.PlayerChar == i {
					_col = c_dkgrey;
				}
			}
			
			if _char.check.playable {
				gpu_set_fog(true, c_white, 0, 0);
					draw_sprite_ext(_actChar, _playerCost, _camX + charX + (_gap * i) - 10, _camY + 70 + charY, 0.5, 0.5, 0, _col, 1);
				gpu_set_fog(false, c_black, 0, 0);
					
				draw_sprite_ext(_actChar, _playerCost, _camX + charX + (_gap * i), _camY + 60 + charY, 0.5, 0.5, 0, _col, 1);
			}
		}
	#endregion
	
 	#region //Bottom Shit
		draw_sprite_ext(spr_CharSelectWhiteBar, 0, _camX + 384, _camY + bottomShitY - 120, whiteBarScale, 1, 0, c_white, 1);
	
		for(var i = 0; i < array_length(_charChecking); i++) {
			var _char = _charChecking[i];
			var _col1 = _char.col.main[0];
			var _col2 = _char.col.main[1];
			var _col3 = _char.col.main[2];
			var _col = make_color_rgb(_col1, _col2, _col3);
			var _alpha = 1;
			var _lockAnim = 0;
			var _gap = 120;
			
			if _playerSel == i {
				_lockAnim = lockFrames;
			}
			
			if _char.check.locked && _char.check.playable {
				_alpha = 0.5;
				draw_sprite_ext(spr_FreeplayLock, _lockAnim, _camX + whiteBallX + (_gap * i), _camY + bottomShitY - 190, 1, 1, 0, c_white, 1);
			}
			
			if _char.check.locked {
				_col = c_black;
			}
			
			if i != 0 {
				draw_sprite_ext(spr_CharSelectWhiteBall, whiteBallFrames, _camX + whiteBallX + (_gap * i), _camY + bottomShitY - 120, whiteCircleScale, whiteCircleScale, 0, _col, _alpha);
			}
		}
		
		draw_sprite_ext(spr_CharSelectWhiteCircle, 0, _camX + 384, _camY + bottomShitY - 120, circleScale, circleScale, 0, c_white, 1);
		
		draw_sprite_ext(spr_SonicRushSpikesNorm, srSpikesFrames, _camX + srSpikesX, _camY, 1, 12, 0, global.fullRGB, 1);
		draw_sprite_ext(spr_SonicRushSpikesNorm, -srSpikesFrames + 20, _camX + srSpikesNegaX, _camY, -1, 12, 0, global.fullRGB, 1);
		draw_sprite_ext(spr_SonicRushSpikesNorm, srSpikesFrames, _camX + srSpikesX, _camY, 1, 12, 0, c_white, confirmedOpacity);
		draw_sprite_ext(spr_SonicRushSpikesNorm, -srSpikesFrames + 20, _camX + srSpikesNegaX, _camY, -1, 12, 0, c_white, confirmedOpacity);
		
		draw_sprite_ext(spr_CharSelectBottom, 0, _camX, _camY + bottomShitY, 1.47977, 1, 0, global.fullRGB, 1);
		draw_sprite_ext(spr_CharSelectBottom, 0, _camX, _camY + bottomShitY, 1.47977, 1, 0, c_white, confirmedOpacity);
		
		if _charChecking[_playerSel].check.playable && !_charChecking[_playerSel].check.locked {
			var _gloChar = _charChecking[_playerSel];
			var _colChar = c_white;
			var _costName = _gloChar.costume[_playerCost].name;
			var _logoCol = c_white;
			
			if _gloChar.costume[_playerCost].locked {
				_colChar = c_black;
				_costName = "?????";
			}
			
			if partner {
				if global.SelectedPartner == global.PlayerChar && global.ExtraPart == global.ExtraChar {
					_logoCol = c_dkgray;
				}
			}
			
			draw_sprite_ext(_gloChar.ui.charLogo, 0, _camX + 384, _camY + charNameY + bottomShitY - 95, nameScale, nameScale, 0, _logoCol, 1);
			
			draw_sprite_ext(_gloChar.costume[_playerCost].idleSpr, charSpriteFrames, _camX + 384, _camY + 240 + (charSpriteX - 30), 1, 1, 0, _colChar, charSpriteAlpha);
			
			draw_set_halign(fa_right);
				draw_text_transformed_color(_camX + 725, _camY + 50 + (charSpriteX - 50), scr_LocalText("cost_Cost") + ": " + scr_LocalText(_costName), 1, 1, 0, c_white, c_white, c_white, c_white, charSpriteAlpha);
			draw_set_halign(fa_left);
		}
		
		//draw_sprite_ext(global.PlayerSelection[global.PlayerChar][12][0], 0, _camX + 384, _camY + charNameY + bottomShitY - 95, nameScale, nameScale, 0, c_white, 1);
		
		var _arrowAnim = 0;
		var _arrowAnim2 = 0;
		
		if arrowRight {
			_arrowAnim = arrowFrames;
		} else if arrowLeft {
			_arrowAnim2 = arrowFrames;
		}
		
		draw_sprite_ext(spr_CharSelectArrow, _arrowAnim2, _camX + 214, _camY + bottomShitY - 95, -arrowScale, arrowScale, 0, c_white, 1);
		draw_sprite_ext(spr_CharSelectArrow, _arrowAnim, _camX + 554, _camY + bottomShitY - 95, arrowScale, arrowScale, 0, c_white, 1);
		
		var _iconSprite = _charChecking1[global.PlayerChar].hud.life.normal;
		var _iconSprite2 = _charChecking2[global.PartnerChar].hud.life.normal;
		var _iconBlack = c_white;
		var _iconBlack2 = c_white;
		
		if !partner {
			if _charChecking1[global.PlayerChar].check.locked 
			or _charChecking1[global.PlayerChar].costume[global.PlayerCostume].locked {
				_iconBlack = c_black;
			}
		} else {
			if _charChecking2[global.PartnerChar].check.locked 
			or _charChecking2[global.PartnerChar].costume[global.PartnerCostume].locked {
				_iconBlack2 = c_black;
			}
			
			if global.SelectedPartner == global.PlayerChar && global.ExtraPart == global.ExtraChar {
				_iconBlack2 = c_dkgrey;
			}
		}
		
		var _playerIndex = 0;
		var _partnerSpr = spr_PlayerCPU;
		
		if partner {
			if global.Player2Con != 13 {
				_playerIndex = 1;
				_partnerSpr = spr_Player2;
			} else {
				_playerIndex = 2;
			}
		}
		
		draw_sprite_ext(spr_CharSelectPlayerType, _playerIndex, _camX + 570, _camY - bottomShitY + 582, nameScale - 0.5, nameScale - 0.5, 0, c_white, 1);
		
		draw_sprite_ext(spr_Player1, 3, _camX + 35, _camY + bottomShitY - 155, 0.5, 0.5, 0, c_white, 1);
		draw_sprite_ext(_partnerSpr, 3, _camX + 95, _camY + bottomShitY - 155, 0.5, 0.5, 0, c_white, 1);
		
		draw_sprite_ext(_iconSprite, global.PlayerCostume, _camX + 35, _camY + bottomShitY - 95, circleScale - 0.35, circleScale - 0.35, 0, _iconBlack, 1);
		draw_sprite_ext(_iconSprite2, global.PartnerCostume, _camX + 95, _camY + bottomShitY - 95, circleScale - 0.35, circleScale - 0.35, 0, _iconBlack2, 1);
	#endregion
#endregion
	
#region //Buttons (Kinda)
	#region //Confirm
		var _button = obj_CustomJumpKeySpeed.sprite_index;
		
		if !partner {
			if !_charChecking[global.SelectedPlayer].check.locked {
				draw_sprite_ext(_button, obj_CustomJumpKeySpeed.image_index, _camX + 352, _camY + bottomShitY - 190, 1, 1, 0, c_white, 1);
			}
		} else {
			if !_charChecking[global.SelectedPartner].check.locked {
				draw_sprite_ext(_button, obj_CustomJumpKeySpeed.image_index, _camX + 352, _camY + bottomShitY - 190, 1, 1, 0, c_white, 1);
			}
		}
	#endregion
	
	#region //Extra Chars
		var _extrasText = "title_Extras";
		
		if !partner {
			if global.ExtraChar {
				_extrasText = "charSel_Main";
			}
		} else {
			if global.ExtraPart {
				_extrasText = "charSel_Main";
			}
		}

		draw_sprite_ext(_button, obj_CustomAct2KeySpeed.image_index, _camX + 620, _camY + bottomShitY - 95, 1, 1, 0, c_white, 1);
		draw_text_transformed(_camX + 675, _camY + bottomShitY - 106, scr_LocalText(_extrasText), 0.75, 1, 0);
	#endregion
	
	#region //Costumes
		var _costumeLength = _costumeLength;
	
		if _costumeLength > 1 {
			var _arrowAnim3 = 0;
			var _arrowAnim4 = 0;
			
			if arrowUp {
				_arrowAnim3 = arrowFrames;
			} else if arrowDown {
				_arrowAnim4 = arrowFrames;
			}
			
			draw_sprite_ext(spr_CharSelectArrow, _arrowAnim3, _camX + 350, _camY + 70, arrowScale - 0.75, arrowScale - 0.75, 90, c_white, arrowAlpha);
			draw_sprite_ext(spr_CharSelectArrow, _arrowAnim4, _camX + 350, _camY + 130, arrowScale - 0.75, arrowScale - 0.75, -90, c_white, arrowAlpha);
			draw_sprite_ext(spr_CharSelectCostume, 0, _camX + 350, _camY + 100, 2 + (iconScale), 2 + (iconScale), 0, c_white, arrowAlpha);
			
			draw_set_halign(fa_center);
			draw_set_valign(fa_middle);
				if !partner {
					draw_text_transformed_color(_camX + 350, _camY + 100, string(global.SelectedCostume + 1), 1 + (iconScale), 1 + (iconScale), 0, c_white, c_white, c_white, c_white, arrowAlpha);
				} else {
					draw_text_transformed_color(_camX + 350, _camY + 100, string(global.SelectedCostume + 1), 1 + (iconScale), 1 + (iconScale), 0, c_white, c_white, c_white, c_white, arrowAlpha);
				}
			draw_set_valign(fa_top);
			draw_set_halign(fa_left);
		}
	#endregion

	#region //Ask Girly
		var _charBox2 = scr_GetCharSel(false)[global.SelectedPlayer].ui.box;
		var _cellCol1 = c_white; //Check out my perfect form. It's perfect.
		var _cellCol2 = c_white; //Check out my super perfect form. It's super perfect.
		var _setBoxX = 192;
		
		if askGirlySelect == 0 {
			_cellCol2 = c_grey;
		} else {
			_cellCol1 = c_grey;
		}
		
		askGirlyBoxX = lerp(askGirlyBoxX, _setBoxX * askGirlySelect, 0.25);
		
		draw_sprite_ext(_charBox2, charBoxFrames, _camX + 224, _camY + askGirlyY, 10, 5, 0, c_grey, 1);
		draw_sprite_ext(spr_TextboxTrans, charBoxFrames, _camX + 224, _camY + askGirlyY, 10, 5, 0, c_white, 1);
		
		draw_set_halign(fa_center);
			draw_text_transformed(_camX + 224 + 160, _camY + askGirlyY + 16, scr_LocalText("freeplay_Mix"), 1, 1, 0);
		draw_set_halign(fa_left);
		
		draw_sprite_ext(spr_TextboxTrans, 0, _camX + 256 + (askGirlyBoxX), _camY + askGirlyY + 108 - 32, 2, 2, 0, c_white, 1);
		
		draw_sprite_ext(spr_CharSelectBullshit, 0, _camX + 224 + 64, _camY + askGirlyY + 108, 2, 2, 0, _cellCol1, 1);
		draw_sprite_ext(spr_CharSelectBullshit, 1, _camX + 224 + 256, _camY + askGirlyY + 108, 2, 2, 0, _cellCol2, 1);
	#endregion
	
	#region //Char Disc
		draw_sprite_ext(_charBox2, charBoxFrames, _camX + 224 - 128, _camY + charDiscY, 18, 5, 0, c_grey, 1);
		draw_sprite_ext(spr_TextboxTrans, charBoxFrames, _camX + 224 - 128, _camY + charDiscY, 18, 5, 0, c_white, 1);
		
		draw_set_halign(fa_center);
			draw_text_ext_transformed(_camX + 384, _camY + charDiscY + 12, scr_LocalText("game_CharDisc"), 24, 550, 1, 1, 0);
		draw_set_halign(fa_left);
	#endregion
#endregion
