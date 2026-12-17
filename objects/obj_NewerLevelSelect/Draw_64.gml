display_set_gui_size(768, 432);

#region //Background
	var _srBG = spr_TextboxSonicRushWhite;
	var _srCol = c_white;
	
	if global.MIND {
		_srBG = spr_TextboxSonicRushBlack;
		_srCol = c_black;
	}
	
	sprite_index = _srBG;

	draw_sprite_ext(sprite_index, image_index, 0, 0, 38.5, 22, 0, c_white, 1);
	draw_sprite_ext(spr_Pixel, 0, 0, 0, 384, 216, 0, _srCol, levelWhiteAlpha);
	
	for(var i = 0; i < 20; i++) {
		var _gapX = 60;
		var _text = scr_GetOtherChar()[global.PlayerChar].naming.first;
		var _change = backTextX;
		
		if i % 2 == 0 {
			_text = scr_GetOtherChar("partner")[global.PartnerChar].naming.first;
			_change = otherBackTextX;
		}
		
		var _newX = -_change + (_gapX * i);
		var _jacobAlpharad = 0.75 * backTextAlpha;
		
		draw_text_transformed_color(_newX, _change, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		
		draw_text_transformed_color(_newX + baseTextX * 0.25, _change - baseTextX * 0.25, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX + baseTextX * 0.5, _change - baseTextX * 0.5, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX + baseTextX * 0.75, _change - baseTextX * 0.75, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX + baseTextX, _change - baseTextX, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX + baseTextX * 1.25, _change - baseTextX * 1.25, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX + baseTextX * 1.5, _change - baseTextX * 1.5, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX + baseTextX * 1.75, _change - baseTextX * 1.75, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX + baseTextX * 2, _change - baseTextX * 2, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX + baseTextX * 2.25, _change - baseTextX * 2.25, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		
		draw_text_transformed_color(_newX - baseTextX * 0.25, _change + baseTextX * 0.25, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX - baseTextX * 0.5, _change + baseTextX * 0.5, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX - baseTextX * 0.75, _change + baseTextX * 0.75, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX - baseTextX, _change + baseTextX, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX - baseTextX * 1.25, _change + baseTextX * 1.25, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX - baseTextX * 1.5, _change + baseTextX * 1.5, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX - baseTextX * 1.75, _change + baseTextX * 1.75, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX - baseTextX * 2, _change + baseTextX * 2, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
		draw_text_transformed_color(_newX - baseTextX * 2.25, _change + baseTextX * 2.25, scr_LocalText(_text), 1, 1, 45, c_white, c_white, c_white, c_white, _jacobAlpharad);
	}
	
	draw_sprite_ext(spr_MainMenuBall, 3 * extraScale, -menuX + 100, menuY + 100, 2 + extraScale / 1.5, 2 + extraScale / 1.5, 0, srSpikesCol2, 0.75);
	draw_sprite_ext(spr_MainMenuBall, 4, -menuX + 100, menuY + 100, 2 + extraScale / 4, 2 + extraScale / 4, 0, c_white, 1);
	
	draw_sprite_ext(spr_MainMenuBall, 3 * extraScale, menuX + 650, -menuY + 332, 2 + extraScale / 1.5, 2 + extraScale / 1.5, 0, srSpikesCol, 0.75);
	draw_sprite_ext(spr_MainMenuBall, 4, menuX + 650, -menuY + 332, 2 + extraScale / 4, 2 + extraScale / 4, 0, c_white, 1);
	
	draw_sprite_ext(spr_SonicRushBG, changeCharFrames, 0, 0, 12, 12, 0, merge_color(global.fullRGB, c_black, 0.5), changeCharAlpha);
#endregion

#region //Character Renders
	var _playerType = "idle";
	
	if confirm && levelChoice {
		_playerType = "cheer";
	}
	
	gpu_set_fog(true, srSpikesCol, 0, 1);
		draw_sprite_ext(scr_GetCharFreeplay(_playerType), global.PlayerCostume, char1X + char1XAlt, char1Y + char1YAlt, 0.5 + (extraScale * 0.1), 0.5 + (extraScale * 0.1), char1Angle, c_white, 1);
	gpu_set_fog(false, c_black, 0, 1);
	
	gpu_set_fog(true, srSpikesCol2, 0, 1);
		draw_sprite_ext(scr_GetCharFreeplay(_playerType, "partner", global.PartnerChar), global.PartnerCostume, char2X + char2XAlt, char2Y + char2YAlt, 0.5 + (extraScale * 0.1), 0.5 + (extraScale * 0.1), char2Angle, c_white, 1);
	gpu_set_fog(false, c_black, 0, 1);

	draw_sprite_ext(scr_GetCharFreeplay(_playerType), global.PlayerCostume, char1X + char1XAlt, char1Y + char1YAlt, 0.5, 0.5, char1Angle, c_white, 1);
	draw_sprite_ext(scr_GetCharFreeplay(_playerType, "partner", global.PartnerChar), global.PartnerCostume, char2X + char2XAlt, char2Y + char2YAlt, 0.5, 0.5, char2Angle, c_white, 1);
	
	draw_sprite_ext(sprite_index, image_index, 0, 0, 38.5, 22, 0, c_black, levelAlpha);
#endregion

#region //Makin' Choices (Like Making Fiends)
	#region //Sonic Rush Boss Ball Thing
		var _ballCol = global.fullRGB2;
		var _ballLineCol = global.fullRGB;
		var _ballScale = 1.25 + (extraScale * 0.1);
		var _blackX = 0;
		var _blackY = -5;
		
		if speedStaging or actionStage {
			_blackX = 0;
			_blackY = 5;
		}
		
		if speedLevel {
			_blackX = 5;
			_blackY = 0;
		}
		
		draw_sprite_ext(spr_CharSelectRushBall2, 0, menuBallX + _blackX, menuBallY + _blackY, _ballScale, _ballScale, menuBallAngle, c_black, 1);
		draw_sprite_ext(spr_CharSelectRushBall2, 1, menuBallX + _blackX, menuBallY + _blackY, _ballScale, _ballScale, menuBallAngle, c_black, 1);
		
		draw_sprite_ext(spr_CharSelectRushBall2, 0, menuBallX, menuBallY, _ballScale, _ballScale, menuBallAngle, _ballCol, 1);
		draw_sprite_ext(spr_CharSelectRushBall2, 1, menuBallX, menuBallY, _ballScale, _ballScale, menuBallAngle, _ballLineCol, 1);
		
		if (speedStaging or actionStage) && !speedLevel && !actionLevel {
			draw_sprite_ext(mode[modeChoice].icon, 0, modeX, modeY + 5, modeScale + (extraScale / 4), modeScale + (extraScale / 4), 0, c_black, 1);
			draw_sprite_ext(mode[modeChoice].icon, 0, modeX, modeY, modeScale + (extraScale / 4), modeScale + (extraScale / 4), 0, c_white, 1);
		}
		
		if speedLevel {
			draw_sprite_ext(scr_SStageCheck()[0].stageIcon, 0, mode2X - 5, mode2Y - 5, modeScale + (extraScale / 4), modeScale + (extraScale / 4), 0, c_black, 1);
			draw_sprite_ext(scr_SStageCheck()[0].stageIcon, 0, mode2X, mode2Y, modeScale + (extraScale / 4), modeScale + (extraScale / 4), 0, c_white, 1);
		}
	#endregion
	
	#region //Name Shit
		var _check = mode[modeChoice];
		var _locking = _check.locked;
		var _nameThing = _check.nameIcon;
		var _scale = 1;
		var _nameX = nameX;
		var _nameY = nameY + (extraScale * 5);
		
		if speedStaging {
			if !speedLevel {
				_check = scr_SStageCheck()[0];
				_locking = _check.locked;
				_nameThing = _check.stageName;
				_scale = 0.5;
				_nameY = nameY - (extraScale * 5);
			} else {
				_check = global.speedStageData[global.S_StageSelected][global.SpeedSelected];
				_locking = _check.locked;
				_nameThing = _check.level_Sprite;
				_nameX = nameX + (extraScale * 5);
				_nameY = nameY;
			}
		} else if actionStage {
			
		}
		
		if !_locking {
			draw_sprite_ext(_nameThing, mindFrames, _nameX + _blackX, _nameY + _blackY, _scale, _scale, 0, c_black, nameAlpha);
			draw_sprite_ext(_nameThing, mindFrames, _nameX, _nameY, _scale, _scale, 0, c_white, nameAlpha);
		}
	#endregion
	
	#region //Modes
		if !speedStaging && !actionStage {
			for(var i = 0; i < array_length(mode); i++) {
				var _check = mode[i];
				var _rotX = lengthdir_x(111 + (extraScale / 0.1), menuBallAngle + ((360 / array_length(mode)) * i) - 90);
				var _rotY = lengthdir_y(111 + (extraScale / 0.1), menuBallAngle + ((360 / array_length(mode)) * i) - 90);
				var _modeCol = c_grey;
				var _lockFrames = 0;
			
				if i == modeChoice && !_check.locked {
					_modeCol = c_white;
				} else if _check.locked {
					_modeCol = c_dkgrey;
				
					if lock && modeChoice == i {
						_lockFrames = lockFrames;
					}
				}
			
				draw_sprite_ext(_check.icon, 0, menuBallX + _rotX, menuBallY + _rotY - 5, 1, 1, 0, c_black, 1);
				draw_sprite_ext(_check.icon, 0, menuBallX + _rotX, menuBallY + _rotY, 1, 1, 0, _modeCol, 1);
			
				if _check.locked {
					draw_sprite_ext(spr_FreeplayLock, _lockFrames, menuBallX + _rotX, menuBallY + _rotY, 1, 1, 0, c_white, 1);
				}
			}
		} else
	#endregion
	
	//Speed Stage
	#region //Stage Choices
		if speedStaging {
			#region //Stages
				if !speedLevel {
					for(var i = 0; i < array_length(global.speedStageData); i++) {
						var _checkAlt = global.speedStageData[i][0];
						var _rotX = lengthdir_x(111 + (extraScale / 0.1), menuBallAngle + ((360 / array_length(global.speedStageData)) * i) + 90);
						var _rotY = lengthdir_y(350 + (extraScale / 0.1), menuBallAngle + ((360 / array_length(global.speedStageData)) * i) + 90);
						var _modeCol = c_grey;
						var _lockFrames = 0;
			
						if i == global.S_StageSelected && !_checkAlt.locked {
							_modeCol = c_white;
						} else if _checkAlt.locked {
							_modeCol = c_dkgrey;
				
							if lock && global.S_StageSelected == i {
								_lockFrames = lockFrames;
							}
						}
						
						draw_sprite_ext(_checkAlt.stageIcon, 0, menuBallX + _rotX, 241 + menuBallY + _rotY + 5, 1, 1, 0, c_black, 1);
						draw_sprite_ext(_checkAlt.stageIcon, 0, menuBallX + _rotX, 241 + menuBallY + _rotY, 1, 1, 0, _modeCol, 1);
			
						if _checkAlt.locked {
							draw_sprite_ext(spr_FreeplayLock, _lockFrames, menuBallX + _rotX, 241 + menuBallY + _rotY, 1, 1, 0, c_white, 1);
						}
					}
				} else
			#endregion
			
			#region //Levels
				{
					for(var i = 1; i < array_length(global.speedStageData[global.S_StageSelected]); i++) {
						var _checkAlt = global.speedStageData[global.S_StageSelected][i];
						var _rotX = lengthdir_x(111 + (extraScale / 0.1), menuBallAngle + ((360 / (array_length(global.speedStageData[global.S_StageSelected]) - 1)) * (i)));
						var _rotY = lengthdir_y(111 + (extraScale / 0.1), menuBallAngle + ((360 / (array_length(global.speedStageData[global.S_StageSelected]) - 1)) * (i)));
						var _modeCol = c_grey;
						var _lockFrames = 0;
			
						if i == global.SpeedSelected && !_checkAlt.locked {
							_modeCol = c_white;
						} else if _checkAlt.locked {
							_modeCol = c_dkgrey;
				
							if lock && global.SpeedSelected == i {
								_lockFrames = lockFrames;
							}
						}
						
						draw_sprite_ext(_checkAlt.level_Icon, 0, menuBallX + _rotX - 5, menuBallY + _rotY, 1, 1, 0, c_black, 1);
						draw_sprite_ext(_checkAlt.level_Icon, 0, menuBallX + _rotX, menuBallY + _rotY, 1, 1, 0, _modeCol, 1);
			
						if _checkAlt.locked {
							draw_sprite_ext(spr_FreeplayLock, _lockFrames, menuBallX + _rotX, menuBallY + _rotY, 1, 1, 0, c_white, 1);
						}
					}
					
					draw_sprite_ext(scr_SStageCheck()[0].stageName, mindFrames, otherNameX + (extraScale * 3) - 5, otherNameY, 0.5, 0.5, 0, c_black, 1);
					draw_sprite_ext(scr_SStageCheck()[0].stageName, mindFrames, otherNameX + (extraScale * 3), otherNameY, 0.5, 0.5, 0, c_white, 1);
				}
			#endregion
		}
	#endregion
	
	#region //Chosen Level
		var _checkSpeed = scr_SLevelCheck();
		//var _checkAction = global.actionStageData[global.A_StageSelected][global.ActionSelected];
		var _levelX = 580;
		var _levelY = 216;
		var _frameShit = rankFrames;
		var _boxCol = c_white;
		
		if _checkSpeed.rank == 6 {
			_boxCol = c_fuchsia;
		}
		
		//Animation Checks
		if _checkSpeed.mind {
			_frameShit = mindFrames;
		}
		
		#region //Speed Description (This WAS supposed to be the level description, but it looked ass so it's for the secrets.)
			if levelScaleX > 8.9 {
				descScaleX = lerp(descScaleX, -7, 0.15);
			} else {
				descScaleX = lerp(descScaleX, 0, 0.15);
			}
				
			if descScaleX <= -0.35 {
				draw_sprite_ext(spr_TextboxRushMenu, image_index, _levelX - 30, _levelY - 200 + 5, descScaleX, 1, 0, c_black, 1);
				draw_sprite_ext(spr_TextboxRushMenu, image_index, _levelX - 30, _levelY - 130 + 5, -3 * (abs(descScaleX) / 7), 1, 0, c_black, 1);
				
				draw_sprite_ext(spr_TextboxRushMenu, image_index, _levelX - 30, _levelY - 200, descScaleX, 1, 0, _boxCol, 1);
				draw_sprite_ext(spr_TextboxRushMenu, image_index, _levelX - 30, _levelY - 130, -3 * (abs(descScaleX) / 7), 1, 0, _boxCol, 1);
				
				if descScaleX <= -6.95 {
					#region //J.S.R. Sprays & C90 Cassette
						var _musicSpray = spr_CassetteC90;
						var _musicCol = c_white;
				
						if global.MIND {
							_musicSpray = spr_CassetteC90Collected;
						}
					
						if _checkSpeed.musicSecret {
							if global.MIND {
								_musicCol = srSpikesCol;
							}
						} else {
							_musicSpray = spr_CassetteC90Collected;
						}
				
						draw_sprite_ext(_musicSpray, rankFrames * (16 / 15), _levelX - 425, _levelY - 169, 1, 1, 0, _musicCol, 1);
				
						for(var sp = 0; sp < array_length(scr_SLevelCheck().jsrSecrets); sp++) {
							var _sprayCheck = scr_SLevelCheck().jsrSecrets;
							var _sprayGap = 40;
							var _spraySpr = sprays[sp][global.MIND];
							var _sprayCol = c_white;
						
							if _sprayCheck[sp] {
								if global.MIND {
									_sprayCol = sprays[sp][2];
								}
							} else {
								_spraySpr = sprays[sp][1];
							}
						
							draw_sprite_ext(_spraySpr, 0, _levelX - 360 + (_sprayGap * sp), _levelY - 169, 1, 1, 0, _sprayCol, 1);
						}
					#endregion
					
					#region //Boombox
						var _jukeCol = c_black;
						var _jukeBox = 0;
						
						if scr_SLevelCheck().complete {
							if global.Jukebox == 0 {
								_jukeCol = c_grey;
							} else {
								_jukeCol = c_white;
								_jukeBox = global.Jukebox - 1;
							}
						}
					
						draw_sprite_ext(spr_FreeplayBoombox, _jukeBox, _levelX - 178, _levelY - 94, 1, 1, 0, _jukeCol, 1);
						draw_sprite_ext(spr_FreeplayBoombox, 2, _levelX - 178, _levelY - 94, 1, 1, 0, c_white, 1);
						draw_sprite_ext(global.ConSpr, global.ConS_B, _levelX - 300, _levelY - 98, 1, 1, 0, c_white, 1);
					#endregion
				}
			}
		#endregion
		
		if levelScaleX > 0.05 {
			draw_sprite_ext(spr_TextboxSonicRush, image_index, _levelX - 5, _levelY, levelScaleX, levelScaleY, 0, c_black, 1);
			draw_sprite_ext(spr_TextboxSonicRush, image_index, _levelX, _levelY, levelScaleX, levelScaleY, 0, _boxCol, 1);
		}
			
		if levelScaleX > 8.9 {
			#region //Speed
				levTime = scr_Approach(levTime, ceil(_checkSpeed.gameTime), 5);
				levScore = scr_Approach(levScore, ceil(_checkSpeed.gameScore), 5);
				levRing = scr_Approach(levRing, ceil(_checkSpeed.rings), 5);
				levEnemy = scr_Approach(levEnemy, ceil(_checkSpeed.enemies), 5);
			
				draw_sprite_ext(ranks[_checkSpeed.rank][_checkSpeed.mind], _frameShit, _levelX - 85, _levelY - 165, 1.25, 1.25, 0, c_white, 1);
				draw_sprite_ext(_checkSpeed.partner_Sprite, _checkSpeed.partner_Costume, _levelX + 85, _levelY - 165, 1.25, 1.25, 0, c_white, 1);
				draw_sprite_ext(_checkSpeed.player_Sprite, _checkSpeed.player_Costume, _levelX, _levelY - 165, 1.25, 1.25, 0, c_white, 1);
				
				draw_set_halign(fa_middle);
				draw_set_font(global.Freeplay);
					for(var l = 0; l < 4; l++) {
						var _levelCheck = scr_SLevelCheck();
						var _gapY = 81;
						var _newY = -120 + _levelY + (_gapY * l);
						var _scaleShit = 1;
						var _textWidth = 0;
						var _reqSpr = spr_HUDClockNew;
						var _reqSpr2 = spr_HUDClockNew;
						var _reqCol = global.fullRGB;
						var _reqCol2 = merge_color(global.fullRGB2, c_black, 0.5);
						var _reqScale = 1;
						var _reqExtraX = 0;
						var _fullText = " ";
						
						//Checkin'
						var _rankCheck = _levelCheck.rankTime;
						var _charCheck = _levelCheck.player_SpriteTime;
						var _costCheck = _levelCheck.player_CostumeTime;
						var _partCheck = _levelCheck.partner_SpriteTime;
						var _pCostCheck = _levelCheck.partner_CostumeTime;
						
						//Time
						if l == 0 {
							var _min = scr_ConvertMinutes(levTime);
							var _sec = scr_ConvertSeconds(levTime);
							var _milliSec = scr_ConvertMilliseconds(levTime);
							
							_fullText = scr_ConvertTime(_min, _sec, _milliSec);
							_textWidth = string_width(_fullText);
							_reqExtraX = 0;
							_reqExtraX = 75;
							
							if global.MIND {
								_reqSpr = spr_HUDClockNewHead;
								_reqSpr2 = spr_HUDClockNewHead;
							}
						}
						
						//Score
						if l == 1 {
							var _gScore = levScore;
							
							_rankCheck = _levelCheck.rankScore;
							_charCheck = _levelCheck.player_SpriteScore;
							_costCheck = _levelCheck.player_CostumeScore;
							_partCheck = _levelCheck.partner_SpriteScore;
							_pCostCheck = _levelCheck.partner_CostumeScore;
							_fullText = scr_ConvertVars(_gScore);
							_textWidth = string_width(_fullText);
							_reqScale = 1;
							_reqExtraX = -65;
							
							if global.MIND {
								_reqSpr = spr_HUDPointsNewHeadK;
							} else {
								if _checkSpeed.player_Char == -1 {
									_reqSpr = spr_HUDPointsNewK;
								} else {
									if global.PlayerSelection[_checkSpeed.player_Char].check.girly {
										_reqSpr = spr_HUDPointsNewL;
									} else {
										_reqSpr = spr_HUDPointsNewK;
									}
								}
							}
							
							if global.MIND {
								_reqSpr2 = spr_HUDPointsNewHeadL;
							} else {
								if _checkSpeed.partner_Char == -1 {
									if _checkSpeed.player_Char == -1 {
										_reqSpr2 = spr_HUDPointsNewL;
									} else {
										if global.PlayerSelection[_checkSpeed.player_Char].check.girly {
											_reqSpr2 = spr_HUDPointsNewL;
										} else {
											_reqSpr2 = spr_HUDPointsNewK;
										}
									}
								} else {
									if global.PlayerSelection[_checkSpeed.partner_Char].check.girly {
										_reqSpr2 = spr_HUDPointsNewL;
									} else {
										_reqSpr2 = spr_HUDPointsNewK;
									}
								}
							}
						}
						
						//Trinkets
						if l == 2 {
							var _tRings = levRing;
							
							_rankCheck = _levelCheck.rings_Rank;
							_charCheck = _levelCheck.player_SpriteRings;
							_costCheck = _levelCheck.player_CostumeRings;
							_partCheck = _levelCheck.partner_SpriteRings;
							_pCostCheck = _levelCheck.partner_CostumeRings;
							_fullText = string(scr_ConvertVars(_tRings, 4));
							_textWidth = string_width(_fullText);
							_reqScale = 1;
							_reqExtraX = -18;
							
							if global.MIND {
								_reqSpr = spr_EmblemKappa4thHead;
							} else {
								if _checkSpeed.player_Char == -1 {
									_reqSpr = spr_EmblemKappaRush;
								} else {
									_reqSpr = global.PlayerSelection[_checkSpeed.player_Char].hud.boost.rushEmblem;
								}
							}
							
							if global.MIND {
								_reqSpr2 = spr_EmblemLucifer4thHead;
							} else {
								if _checkSpeed.partner_Char == -1 {
									if _checkSpeed.player_Char == -1 {
										_reqSpr2 = spr_EmblemLuciferRush;
									} else {
										_reqSpr2 = global.PlayerSelection[_checkSpeed.player_Char].hud.boost.rushEmblem;
									}
								} else {
									_reqSpr2 = global.PlayerSelection[_checkSpeed.partner_Char].hud.boost.rushEmblem;
								}
							}
						}
						
						//Enemies
						if l == 3 {
							var _eggman = levEnemy;
							
							_rankCheck = _levelCheck.enemy_Rank;
							_charCheck = _levelCheck.player_SpriteEnemy;
							_costCheck = _levelCheck.player_CostumeEnemy;
							_partCheck = _levelCheck.partner_SpriteEnemy;
							_pCostCheck = _levelCheck.partner_CostumeEnemy;
							_fullText = scr_ConvertVars(_eggman, 3);
							_textWidth = string_width(_fullText);
							_reqExtraX = 0;
							_reqScale = 1;
							
							if global.MIND {
								_reqSpr = spr_HUDEnemyNewHead;
								_reqSpr2 = spr_HUDEnemyNewHead;
							} else {
								_reqSpr = spr_HUDEnemyNew;
								_reqSpr2 = spr_HUDEnemyNew;
							}
						}
						
						draw_set_font(global.FreeplayDimFont);
							draw_text_transformed_color(_levelX, _newY - 5, string(_fullText), 1, 1, 0, _reqCol2, _reqCol2, _reqCol2, _reqCol2, 1);
						draw_set_font(global.FreeplayFont);
						
						draw_text_transformed_color(_levelX, _newY - 5, string(_fullText), 1, 1, 0, c_white, c_white, _reqCol, _reqCol, 1);
						
						draw_sprite_ext(_reqSpr, _frameShit, _levelX + _textWidth - 20 + _reqExtraX, _newY + 10, _reqScale, _reqScale, 0, c_white, 1);
						draw_sprite_ext(_reqSpr2, _frameShit, _levelX - _textWidth + 20 - _reqExtraX, _newY + 10, _reqScale, _reqScale, 0, c_white, 1);
						
						draw_sprite_ext(ranks[_rankCheck][_levelCheck.mind], _frameShit, _levelX - 60, _newY + 50, _scaleShit, _scaleShit, 0, c_white, 1);
						draw_sprite_ext(_partCheck, _pCostCheck, _levelX + 70, _newY + 50, _scaleShit, _scaleShit, 0, c_white, 1);
						draw_sprite_ext(_charCheck, _costCheck, _levelX + 30, _newY + 50, _scaleShit, _scaleShit, 0, c_white, 1);
					}
				draw_set_font(global.font_main);
				draw_set_halign(fa_left);
			#endregion
		} else {
			levTime = 0;
			levScore = 0;
			levRing = 0;
			levEnemy = 0;
		}
	#endregion
#endregion

#region //Sonic Rush Spikes
	var _spikes = spr_SonicRushSpikesNorm;
	
	if global.MIND {
		_spikes = spr_SonicRushSpikesHead;
	}
	
	draw_sprite_ext(_spikes, srSpikesFrames, srSpikesX, 0, 1, 13, 0, srSpikesCol, 1);
	draw_sprite_ext(_spikes, 20 - srSpikesFrames, 768 - srSpikesX, 0, -1, 13, 0, srSpikesCol2, 1);
#endregion

#region //Sonic Rush Results Things
	var _srBottom = spr_CharSelectBottom
	
	if global.MIND {
		_srBottom = spr_CharSelectBottomHead;
	}
	
	draw_sprite_ext(_srBottom, 0, 0, -70 + srSpikesX - extraBottomY, 1.47977, -1, 0, srSpikesCol, 1);
	draw_sprite_ext(_srBottom, 0, 0, 502 - srSpikesX + extraBottomY, 1.47977, 1, 0, srSpikesCol2, 1);
	
	draw_sprite_ext(scr_GetOtherChar()[global.PlayerChar].ui.charLogo, 0, 384, 407 - srSpikesX + extraBottomY, 0.75 + (extraScale * 0.25), 0.75 + (extraScale * 0.25), 0, c_white, 1);
	draw_sprite_ext(scr_GetOtherChar("partner")[global.PartnerChar].ui.charLogo, 0, 384, 25 + srSpikesX - extraBottomY, 0.75 + (extraScale * 0.25), 0.75 + (extraScale * 0.25), 0, c_white, 1);
#endregion