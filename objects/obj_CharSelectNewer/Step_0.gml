getCharacterControls();
getCharacterControlsP2Alt();

#region //Extras
	var _p1CharLength = array_length(global.PlayerSelection) - 1;
	var _p1ExtraLength = array_length(global.ExtraSelection) - 1; //Crazy name
	var _charCheck = scr_GetOtherChar();
	var _charLength = _p1CharLength;
			
	if global.ExtraChar {
		_charLength = _p1ExtraLength;
	}
	
	var _p2CharLength = array_length(global.PlayerSelection) - 1;
	var _p2ExtraLength = array_length(global.ExtraSelection) - 1;
	var _partCheck = scr_GetOtherChar("p2");
	var _partLength = _p2CharLength;
			
	if global.ExtraPart {
		_partLength = _p2ExtraLength;
	}
	
	//BG Shit
	if !global.SimplifyVFX {
		image_speed = 1;
	} else {
		image_speed = 0;
	}
	
	bgCol1 = lerp(bgCol1, setBGCol1, 0.025);
	bgCol2 = lerp(bgCol2, setBGCol2, 0.025);
	bgCol3 = lerp(bgCol3, setBGCol3, 0.025);
	
	if bgColTimer > 0 {
		bgColTimer--;
	} else {
		bgColDone = !bgColDone;
		bgColTimer = bgColFrames;
	}
	
	if bgColDone {
		setBGCol1 = scr_GetOtherChar("p2")[global.PartnerChar].col.main[0];
		setBGCol2 = scr_GetOtherChar("p2")[global.PartnerChar].col.main[1];
		setBGCol3 = scr_GetOtherChar("p2")[global.PartnerChar].col.main[2];
	} else {
		setBGCol1 = scr_GetOtherChar()[global.PlayerChar].col.main[0];
		setBGCol2 = scr_GetOtherChar()[global.PlayerChar].col.main[1];
		setBGCol3 = scr_GetOtherChar()[global.PlayerChar].col.main[2];
	}
	
	if bothChars {
		confirmedBack = lerp(confirmedBack, 1, 0.15);
	} else {
		confirmedBack = lerp(confirmedBack, 0, 0.15);
	}
	
	//BPM
	scr_BPMStep();
	
	if !global.SimplifyVFX {	
		if scr_GetMainBeat() < scr_GetBeatProg() {
			extraScale = 1;
		}
	}
	
	extraScale = lerp(extraScale, 0, 0.1);
	
	//White-Out Confirm Thing
	confirmedOpacity = lerp(confirmedOpacity, 0, 0.05);
	
	//Confirm Player Shit
	if playerCon > 0 {
		playerCon--;
	}
	
	//Lock Anim
	for(var i = 0; i < 2; i++) {
		if lockAnim[i] && !global.SimplifyVFX {
			if lockFrames[i] < 5 {
				lockFrames[i] += 1 / 4;
			} else {
				lockAnim[i] = false;
				lockFrames[i] = 0;
			}
		}
	}
#endregion

#region //Change Player & Partner
	global.PlayerChar = global.SelectedPlayer;
	global.PlayerCostume = global.SelectedCostume;
	
	global.PartnerChar = global.SelectedPartner;
	global.PartnerCostume = global.SelectedPartCost;
#endregion

#region //Animations
	#region //Regardless
		//SR Spikes
		if !global.SimplifyVFX {
			if srSpikesFrames < 19 {
				srSpikesFrames++;
			} else {
				srSpikesFrames = 0;
			}
		}
		
		//Char Icons
		for(var i = 0; i < 2; i++) {
			var _player = "player";
			var _vari = global.SelectedPlayer;
			var _check = playerDone;
			
			if i == 1 {
				_player = "p2";
				_vari = global.SelectedPartner;
				_check = partnerDone;
			}
			
			if _check {
				iconType[i] = "cheer";
			
				if iconFrames[i] < sprite_get_number(scr_GetCharLife(iconType[0], _player, _vari)) - 1 {
					iconFrames[i] += 1 / 4;
				} else {
					iconFrames[i] = sprite_get_number(scr_GetCharLife(iconType[0], _player, _vari)) - 1;
				}
			} else {
				if iconFrames[i] > 0 {
					iconFrames[i] -= 1 / 4;
				} else {
					iconType[i] = "normal";
				}
			}
			
			if cancel[i] {
				if cancelTimer[i] > 0 {
					cancelTimer[i]--;
				} else {
					cancel[i] = false;
				}
			} else {
				cancelTimer[i] = cancelFrames[i];
			}
		}
		
		//Boxes
		for(var i = 0; i < 2; i++) {
			var _char = scr_GetOtherChar()[global.SelectedPlayer];
			
			if i == 1 {
				_char = scr_GetOtherChar("p2")[global.SelectedPartner];
			}
			
			if boxFrames[i] < sprite_get_number(_char.ui.box) - 1 {
				if !global.SimplifyVFX {
					boxFrames[i] += boxAnim[i];
				}
			} else {
				boxFrames[i] = 0;
			}
		}
		
		//Names
		if charNameY < 431 {
			if !global.SimplifyVFX && confirmedTimer > 0 {
				charNameY++;
			}
		} else {
			charNameY = 216;
		}
		
		//Char Movement
		menuAngle[0] = lerp(menuAngle[0], global.SelectedPlayer * -(360 / _charLength), 0.15);
		charPosX[0] = lerp(charPosX[0], 0, 0.15);
		prevPosX[0] = lerp(prevPosX[0], -500, 0.15);
		
		menuAngle[1] = lerp(menuAngle[1], global.SelectedPartner * (360 / _partLength), 0.15);
		charPosX[1] = lerp(charPosX[1], 0, 0.15);
		prevPosX[1] = lerp(prevPosX[1], 500, 0.15);
	#endregion
	
	if confirmedTimer <= 0 && !bothChars {
		srSpikesX = lerp(srSpikesX, -400, 0.1);
		mainMenuAlpha = lerp(mainMenuAlpha, 1, 0.15);
		charNameY = lerp(charNameY, 0, 0.15);
		charPosX[0] = lerp(charPosX[0], -800, 0.1);
		charPosX[1] = lerp(charPosX[1], 800, 0.1);
		
		for(var i = 0; i < 2; i++) {
			iconAngle[i] = lerp(iconAngle[i], 720, 0.1);
			iconScale[i] = lerp(iconScale[i], 0, 0.1);
			ballScale[i] = lerp(ballScale[i], 0, 0.1);
		}
	} else {
		srSpikesX = lerp(srSpikesX, 0, 0.1);
		
		for(var i = 0; i < 2; i++) {
			iconAngle[i] = lerp(iconAngle[i], 0, 0.1);
			iconScale[i] = lerp(iconScale[i], 1, 0.1);
			ballScale[i] = lerp(ballScale[i], 1.25, 0.1);
			
			if !global.SimplifyVFX {
				ballAngle[i] += 10;
			}
		}
	}
#endregion

if !confirmed {
	#region //Check if both are done
		if playerDone && partnerDone {
			confirmed = true;
			bothChars = true;
		}
	#endregion
	
	#region //Navigation
		#region //P1
			#region //Swap Chars
				if left_Key or right_Key or up_Key or down_Key {
					if !playerDone {
						moveTimer[0]--;
					}
				} else {
					moveTimer[0] = 1;
				}
			
				if moveTimer[0] <= 0 {
					moveTimer[0] = moveFrames[0];
					obj_SFXManager.homingLockOn = true;
				
					if right_Key or down_Key {
						do {
							iconAngle[0] = 720;
							iconScale[0] = 0;
							prevChar[0] = global.SelectedPlayer;
							prevPosX[0] = charPosX[0];
							charPosX[0] = -500;
							
							if global.SelectedPlayer < _charLength {
								if global.SelectedCostume > array_length(_charCheck[global.SelectedPlayer + 1].costume) - 1 {
									global.SelectedCostume = array_length(_charCheck[global.SelectedPlayer + 1].costume) - 1;
								}
							
								global.SelectedPlayer++;
							} else {
								if global.SelectedCostume > array_length(_charCheck[1].costume) - 1 {
									global.SelectedCostume = array_length(_charCheck[1].costume) - 1;
								}
							
								global.SelectedPlayer = 1;
								menuAngle[0] = -(360 / (_charLength)) + (360 / (_charLength));
							}
						} until (_charCheck[global.SelectedPlayer].check.playable); //Skip unplayable characters
					}
				
					if left_Key or up_Key {
						do {
							iconAngle[0] = 720;
							iconScale[0] = 0;
							prevChar[0] = global.SelectedPlayer;
							prevPosX[0] = charPosX[0];
							charPosX[0] = -500;
							
							if global.SelectedPlayer > 1 {
								if global.SelectedCostume > array_length(_charCheck[global.SelectedPlayer - 1].costume) - 1 {
									global.SelectedCostume = array_length(_charCheck[global.SelectedPlayer - 1].costume) - 1;
								}
							
								global.SelectedPlayer--;
							} else {
								if global.SelectedCostume > array_length(_charCheck[_charLength].costume) - 1 {
									global.SelectedCostume = array_length(_charCheck[_charLength].costume) - 1;
								}
							
								global.SelectedPlayer = _charLength;
								menuAngle[0] = -360 - (360 / _charLength);
							}
						} until (_charCheck[global.SelectedPlayer].check.playable); //Skip unplayable characters
					}
				}
			#endregion
			
			#region //Check Extra Chars
				if action1_Key && !playerDone {
					obj_SFXManager.menuPop = true;
					ballScale[0] = 0;
					iconScale[0] = 0;
					iconAngle[0] = 720;
					charPosX[0] = -500;
					
					if !global.ExtraChar {
						if global.SelectedPlayer > array_length(global.ExtraSelection) - 1 {
							global.SelectedPlayer = array_length(global.ExtraSelection) - 1;
							global.PlayerChar = array_length(global.ExtraSelection) - 1;
							prevChar[0] = array_length(global.ExtraSelection) - 1;
						}
						
						if global.SelectedCostume > array_length(global.ExtraSelection[global.SelectedPlayer].costume) - 1 {
							global.SelectedCostume = array_length(global.ExtraSelection[global.SelectedPlayer].costume) - 1;
							global.PlayerCostume = array_length(global.ExtraSelection[global.SelectedPlayer].costume) - 1;
						}
					} else {
						if global.SelectedPlayer > array_length(global.PlayerSelection) - 1 {
							global.SelectedPlayer = array_length(global.PlayerSelection) - 1;
							global.PlayerChar = array_length(global.PlayerSelection) - 1;
							prevChar[0] = array_length(global.PlayerSelection) - 1;
						}
						
						if global.SelectedCostume > array_length(global.PlayerSelection[global.SelectedPlayer].costume) - 1 {
							global.SelectedCostume = array_length(global.PlayerSelection[global.SelectedPlayer].costume) - 1;
							global.PlayerCostume = array_length(global.PlayerSelection[global.SelectedPlayer].costume) - 1;
						}
					}
					
					global.ExtraChar = !global.ExtraChar;
				}
			#endregion
			
			#region //Confirm Char
				if (jump_Key or pause_Key) && !playerDone {
					if _charCheck[global.SelectedPlayer].check.locked or _charCheck[global.SelectedPlayer].costume[global.SelectedCostume].locked {
						lockAnim[0] = true;
						obj_SFXManager.funkinLocked = true;
					} else {
						if global.SelectedPlayer == global.SelectedPartner && global.ExtraChar == global.ExtraPart && partnerDone {
							obj_SFXManager.menuCancel = true;
						} else {
							playerDone = true;
							playerCon = 2;
							global.Girly = _charCheck[global.SelectedPlayer].check.girly;
							obj_SFXManager.funkinCheckpoint = true;
						
							if !global.SimplifyVFX {
								confirmedOpacity = 1;
							}
						}
					}
				}
			#endregion
			
			#region //Cancel
				if action_Key && playerCon <= 0 {
					obj_SFXManager.UNDERTALEBombFly = true;
					
					if playerDone {
						playerDone = false;
						cancel[0] = true;
					} else {
						confirmed = true;
						set_song_ingame(noone, 30);
						
						iconAngle[0] = 720;
						iconScale[0] = 0;
						prevChar[0] = global.SelectedPlayer;
						prevPosX[0] = charPosX[0];
						charPosX[0] = -500;
						
						iconAngle[1] = 720;
						iconScale[1] = 0;
						prevChar[1] = global.SelectedPartner;
						prevPosX[1] = charPosX[1];
						charPosX[1] = 500;
							
						global.SelectedPlayer = setPlayer;
						global.SelectedPartner = setPartner;
						global.PlayerChar = setPlayer;
						global.PartnerChar = setPartner;
							
						global.PlayerCostume = setPlayCost;
						global.PartnerCostume = setPartCost;
							
						global.ExtraChar = setExtraChar;
						global.ExtraPart = setExtraPart;
						
						global.Girly = setGirly;
					}
				}
			#endregion
		#endregion
		
		#region //P2
			var _left = left_Key2;
			var _right = right_Key2;
			var _up = up_Key2;
			var _down = down_Key2;
			var _jump = jump_Key2;
			var _action = action_Key2;
			var _action1 = action1_Key2;
			var _pause = pause_Key2;
			
			if global.Player2Con == 13 && playerDone {
				_left = left_Key;
				_right = right_Key;
				_up = up_Key;
				_down = down_Key;
				_jump = jump_Key;
				_action = action_Key;
				_action1 = action1_Key;
				_pause = pause_Key;
			}
			
			#region //Swap Chars
				if _left or _right or _up or _down {
					if !partnerDone {
						moveTimer[1]--;
					}
				} else {
					moveTimer[1] = 1;
				}
			
				if moveTimer[1] <= 0 {
					moveTimer[1] = moveFrames[1];
					obj_SFXManager.homingLockOn = true;
				
					if _right or _down {
						do {
							iconAngle[1] = 720;
							iconScale[1] = 0;
							prevChar[1] = global.SelectedPartner;
							prevPosX[1] = charPosX[1];
							charPosX[1] = 500;
							
							if global.SelectedPartner < _partLength {
								if global.SelectedPartCost > array_length(_partCheck[global.SelectedPartner + 1].costume) - 1 {
									global.SelectedPartCost = array_length(_partCheck[global.SelectedPartner + 1].costume) - 1;
								}
							
								global.SelectedPartner++;
							} else {
								if global.SelectedPartCost > array_length(_partCheck[1].costume) - 1 {
									global.SelectedPartCost = array_length(_partCheck[1].costume) - 1;
								}
							
								global.SelectedPartner = 1;
								menuAngle[1] = -(360 / (_partLength)) + (360 / (_partLength));
							}
						} until (_partCheck[global.SelectedPartner].check.playable); //Skip unplayable characters
					}
				
					if _left or _up {
						do {
							iconAngle[1] = 720;
							iconScale[1] = 0;
							prevChar[1] = global.SelectedPartner;
							prevPosX[1] = charPosX[1];
							charPosX[1] = 500;
							
							if global.SelectedPartner > 1 {
								if global.SelectedCostume > array_length(_partCheck[global.SelectedPartner - 1].costume) - 1 {
									global.SelectedCostume = array_length(_partCheck[global.SelectedPartner - 1].costume) - 1;
								}
							
								global.SelectedPartner--;
							} else {
								if global.SelectedCostume > array_length(_partCheck[_partLength].costume) - 1 {
									global.SelectedCostume = array_length(_partCheck[_partLength].costume) - 1;
								}
							
								global.SelectedPartner = _partLength;
								menuAngle[1] = 360 + (360 / _partLength);
							}
						} until (_partCheck[global.SelectedPartner].check.playable); //Skip unplayable characters
					}
				}
			#endregion
			
			#region //Check Extra Chars
				if _action1 && !partnerDone {
					obj_SFXManager.menuPop = true;
					ballScale[1] = 0;
					iconScale[1] = 0;
					iconAngle[1] = 720;
					charPosX[1] = 500;
					
					if !global.ExtraPart {
						if global.SelectedPartner > array_length(global.ExtraSelection) - 1 {
							global.SelectedPartner = array_length(global.ExtraSelection) - 1;
							global.PartnerChar = array_length(global.ExtraSelection) - 1;
							prevChar[1] = array_length(global.ExtraSelection) - 1;
						}
						
						if global.SelectedPartCost > array_length(global.ExtraSelection[global.SelectedPartner].costume) - 1 {
							global.SelectedPartCost = array_length(global.ExtraSelection[global.SelectedPartner].costume) - 1;
							global.PartnerCostume = array_length(global.ExtraSelection[global.SelectedPartner].costume) - 1;
						}
					} else {
						if global.SelectedPartner > array_length(global.PlayerSelection) - 1 {
							global.SelectedPartner = array_length(global.PlayerSelection) - 1;
							global.PartnerChar = array_length(global.PlayerSelection) - 1;
							prevChar[1] = array_length(global.PlayerSelection) - 1;
						}
						
						if global.SelectedPartCost > array_length(global.PlayerSelection[global.SelectedPartner].costume) - 1 {
							global.SelectedPartCost = array_length(global.PlayerSelection[global.SelectedPartner].costume) - 1;
							global.PartnerCostume = array_length(global.PlayerSelection[global.SelectedPartner].costume) - 1;
						}
					}
					
					global.ExtraPart = !global.ExtraPart;
				}
			#endregion
			
			#region //Confirm Char
				if (_jump or _pause) && !partnerDone && playerCon <= 0 {
					if _charCheck[global.SelectedPartner].check.locked or _charCheck[global.SelectedPartner].costume[global.SelectedPartCost].locked {
						lockAnim[1] = true;
						obj_SFXManager.funkinLocked = true;
					} else {
						if global.SelectedPartner == global.SelectedPlayer && global.ExtraPart == global.ExtraChar && playerDone {
							obj_SFXManager.menuCancel = true;
						} else {
							partnerDone = true;
							obj_SFXManager.funkinCheckpoint = true;
						
							if !global.SimplifyVFX {
								confirmedOpacity = 1;
							}
						}
					}
				}
			#endregion
			
			#region //Cancel
				if _action {
					if partnerDone {
						obj_SFXManager.UNDERTALEBombFly = true;
						partnerDone = false;
						cancel[1] = true;
					} else {
						if global.Player2Con == 13 {
							obj_SFXManager.UNDERTALEBombFly = true;
							
							global.PartnerChar = setPartner;
							global.SelectedPartner = setPartner;
							global.ExtraPart = setExtraPart;
							
							playerDone = false;
							cancel[0] = true;
							playerCon = 2;
						}
					}
				}
			#endregion
		#endregion
	#endregion
} else {
	if playerDone && partnerDone {
		if bothChars {
			if bothChars {
				if bothCharTimer > 0 {
					bothCharTimer--;
					
					for(var i = 0; i < 2; i++) {
						var _mult = -1;
					
						if i == 1 {
							_mult = 1;
						}
						
						confirmX[i] = scr_Approach(confirmX[i], 100 * _mult, 25);
					}
				} else {
					bothChars = false;
					set_song_ingame(noone, 60);
				}
			}
		} else {
			if confirmedTimer > 0 {
				confirmedTimer--;
				
				for(var i = 0; i < 2; i++) {
					confirmX[i] = scr_Approach(confirmX[i], 1000, 25);
				}
			} else {
				if ballScale[0] <= 0.005 {
					room_goto(rm_FreeplayNewer);
				}
			}
		}
	} else {
		if confirmedTimer > 0 {
			confirmedTimer--;
		} else {
			if ballScale[0] <= 0.005 {
				room_goto(rm_FreeplayNewer);
			}
		}
	}
}

