getCharacterControls();

if !partner {
	global.CostumeNum = array_length(global.PlayerSelection[global.SelectedPlayer].costume);
	
	if global.ExtraChar {
		global.ExtraCostNum = array_length(global.ExtraSelection[global.SelectedPlayer].costume);
	}
} else {
	global.CostumeNum = array_length(global.PlayerSelection[global.SelectedPartner].costume);
	
	if global.ExtraPart {
		global.ExtraCostNum = array_length(global.ExtraSelection[global.SelectedPartner].costume);
	}
}

var _charChecking = global.PlayerSelection;
var _charLength = global.PlayerNum;
var _costumeLength = global.CostumeNum;
var _playerSel = global.SelectedPlayer;
var _playerCost = global.SelectedCostume;

if !partner {
	if global.ExtraChar {
		_charChecking = global.ExtraSelection;
		_charLength = global.ExtraNum;
		_costumeLength = global.ExtraCostNum;
	}
} else {
	if global.ExtraPart {
		_charChecking = global.ExtraSelection;
		_charLength = global.ExtraNum;
		_costumeLength = global.ExtraCostNum;
	}
	
	_playerSel = global.SelectedPartner;
	_playerCost = global.SelectedPartCost;
}

if !global.SimplifyVFX {
	image_speed = 1;
} else {
	image_speed = 0;
}

if !finished {
	#region //Image Alpha
		image_alpha = lerp(image_alpha, 0.35, 0.05);
		arrowAlpha = lerp(arrowAlpha, 1, 0.05);
		
		if charStats or charMoves {
			charY = lerp(charY, 1200, 0.1);
		} else {
			charY = lerp(charY, 0, 0.1);
		}
	#endregion
	
	#region	//Movement & Animation
		bottomShitY = lerp(bottomShitY, 500, 0.1);
		
		if !switchChar && !confirmed {
			#region //Move Shit
				if right_Key && !checkUniversalMoves && !askGirly && !charDisc {
					if !partner {
						do {
					        if global.SelectedPlayer < _charLength - 1 {
								if global.SelectedCostume > array_length(_charChecking[global.SelectedPlayer + 1].costume) - 1 {
									global.SelectedCostume = array_length(_charChecking[global.SelectedPlayer + 1].costume) - 1;
								}
							
								global.SelectedPlayer++;
							} else {
								if global.SelectedCostume > array_length(_charChecking[1].costume) - 1 {
									global.SelectedCostume = array_length(_charChecking[1].costume) - 1;
								}
							
								global.SelectedPlayer = 1;
							}
					    } until (_charChecking[global.SelectedPlayer].check.playable); //Skip unplayable characters
					} else {
						do {
					        if global.SelectedPartner < _charLength - 1 {
								if global.SelectedPartCost > array_length(_charChecking[global.SelectedPartner + 1].costume) - 1 {
									global.SelectedPartCost = array_length(_charChecking[global.SelectedPartner + 1].costume) - 1;
								}
							
								global.SelectedPartner++;
							} else {
								if global.SelectedPartCost > array_length(_charChecking[1].costume) - 1 {
									global.SelectedPartCost = array_length(_charChecking[1].costume) - 1;
								}
							
								global.SelectedPartner = 1;
							}
					    } until (_charChecking[global.SelectedPartner].check.playable); //Skip unplayable characters
					}
					
					obj_SFXManager.homingLockOn = true;
					switchChar = true;
					ballAngle = 0;
					iconAngle = 360;
					ballScale = 0;
					arrowRight = true;
					
					charSpriteAlpha = 0;
					charSpriteX = 0;
				} else if left_Key && !checkUniversalMoves && !askGirly && !charDisc {
					if !partner {
						do {
					        if global.SelectedPlayer > 1 {
								if global.SelectedCostume > array_length(_charChecking[global.SelectedPlayer - 1].costume) - 1 {
									global.SelectedCostume = array_length(_charChecking[global.SelectedPlayer - 1].costume) - 1;
								}
							
								global.SelectedPlayer--;
							} else {
								if global.SelectedCostume > array_length(_charChecking[_charLength - 1].costume) - 1 {
									global.SelectedCostume = array_length(_charChecking[_charLength - 1].costume) - 1;
								}
							
								global.SelectedPlayer = _charLength - 1;
							}
					    } until (_charChecking[global.SelectedPlayer].check.playable); //Skip unplayable characters
					} else {
						do {
					        if global.SelectedPartner > 1 {
								if global.SelectedPartCost > array_length(_charChecking[global.SelectedPartner - 1].costume) - 1 {
									global.SelectedPartCost = array_length(_charChecking[global.SelectedPartner - 1].costume) - 1;
								}
							
								global.SelectedPartner--;
							} else {
								if global.SelectedPartCost > array_length(_charChecking[_charLength - 1].costume) - 1 {
									global.SelectedPartCost = array_length(_charChecking[_charLength - 1].costume) - 1;
								}
							
								global.SelectedPartner = _charLength - 1;
							}
					    } until (_charChecking[global.SelectedPartner].check.playable); //Skip unplayable characters
					}
					
					obj_SFXManager.homingLockOn = true;
					switchChar = true;
					ballAngle = 0;
					iconAngle = 360;
					ballScale = 0;
					arrowLeft = true;
					
					charSpriteAlpha = 0;
					charSpriteX = 0;
				}
			#endregion
			
			#region //White Ball
				if !global.SimplifyVFX {
					whiteBallFrames += whiteBallAnimation;
				}
		
				if whiteBallFrames >= 4 {
					whiteBallFrames = 0;
				}
			#endregion
		} else {
			whiteBallFrames = 4;
		}
		
		#region //Sonic Rush Spikes
			if !global.SimplifyVFX {
				srSpikesFrames += srSpikesAnimation;
			}
		
			if srSpikesFrames >= 19 {
				srSpikesFrames = 0;
			}
			
			srSpikesX = lerp(srSpikesX, 0, 0.1);
			srSpikesNegaX = lerp(srSpikesNegaX, 768, 0.1);
		#endregion
	#endregion
	
	#region //Switch Char & Confirm Char
		if switchChar {
			if (arrowRight or arrowLeft) && !cancelled {
				arrowFrames += arrowAnim;
				
				if arrowFrames >= 5 {
					switchChar = false;
					arrowRight = false;
					arrowLeft = false;
					arrowFrames = 0;
				}
			}
			
			charNameY = lerp(charNameY, 250, 0.2);
		} else if switchCost {
			if (arrowDown or arrowUp) && !cancelled {
				arrowFrames += arrowAnim;
				
				if arrowFrames >= 5 {
					switchCost = false;
					arrowUp = false;
					arrowDown = false;
					arrowFrames = 0;
				}
			}
		} else {
			charNameY = lerp(charNameY, 0, 0.25);
			arrowFrames = 0;
		}
		
		if lockAnim {
			if !global.SimplifyVFX {
				lockFrames += lockAnimation;
			}
			
			if lockFrames >= 5 {
				lockAnim = false;
				lockFrames = 0;
			}
		} else {
			lockFrames = 0;
		}
		
		if !confirmed {
			if (jump_Key or pause_Key) && !cancelled && !checkUniversalMoves {
				if !partner {
					if !askGirly {
						if !_charChecking[global.SelectedPlayer].check.locked && !_charChecking[global.SelectedPlayer].costume[global.SelectedCostume].locked {
							if !_charChecking[global.SelectedPlayer].check.askGirly {
								global.Girly = _charChecking[global.PlayerChar].check.girly;
								confirmed = true;
							
								if !global.SimplifyVFX {
									confirmedOpacity = 1;
								}
								
								obj_SFXManager.funkinCheckpoint = true;
							} else {
								askGirly = true;
								obj_SFXManager.funkinFav = true;
							}
						} else {
							lockAnim = true;
							obj_SFXManager.funkinLocked = true;
						}
					} else {
						global.Girly = askGirlySelect;
						askGirly = false;
						confirmed = true;
					
						if !global.SimplifyVFX {
							confirmedOpacity = 1;
						}
					
						obj_SFXManager.funkinCheckpoint = true;
					}
				} else {
					if !_charChecking[global.SelectedPartner].check.locked && !_charChecking[global.SelectedPartner].costume[global.SelectedPartCost].locked {
						if global.SelectedPartner != global.PlayerChar or global.ExtraPart != global.ExtraChar {
							confirmed = true;
							
							if !global.SimplifyVFX {
								confirmedOpacity = 1;
							}
								
							obj_SFXManager.funkinCheckpoint = true;
							set_song_ingame(noone, 90);
						} else {
							obj_SFXManager.menuCancel = true;
						}
					} else {
						lockAnim = true;
						obj_SFXManager.funkinLocked = true;
					}
				}
			} else {
				if right_Key or left_Key {
					askGirlyTimer--;
				} else {
					askGirlyTimer = 1;
				}
				
				if askGirlyTimer <= 0 {
					askGirlyTimer = askGirlyFrames;
					askGirlySelect = !askGirlySelect;
					obj_SFXManager.menuTap = true;
				}
			}
			
			if !cancelled {
				if action_Key {
					if !partner {
						if !askGirly {
							cancelled = true;
							obj_SFXManager.UNDERTALEBombFly = true;
							set_song_ingame(noone, 30);
							global.SelectedPlayer = setPlayer;
							global.PlayerChar = setPlayer;
							global.PartnerChar = setPartner;
							
							global.PlayerCostume = setPlayCost;
							global.PartnerCostume = setPartCost;
							
							global.ExtraChar = setExtraChar;
							global.ExtraPart = setExtraPart;
						} else {
							askGirly = false;
							obj_SFXManager.menuTap = true;
						}
					} else {
						partner = false;
						obj_SFXManager.UNDERTALEBombFly = true;
						global.PartnerChar = setPartner;
						global.PartnerCostume = setPartCost;
						global.ExtraPart = setExtraPart;
					}
				}
			} else {
				cancelledTimer--;
				
				if cancelledTimer <= 0 {
					finished = true;
				}
			}
			
			confirmedTimer = confirmedFrames;
		} else {
			checkStats = false;
			checkMoves = false;
			checkUniversalMoves = false;
			
			if confirmedTimer > 0 {
				confirmedTimer--;
			} else {
				if !partner {
					partner = true;
					confirmed = false;
					confirmedTimer = confirmedFrames;
					
					global.SelectedPartner = global.PartnerChar;
					global.SelectedPartCost = global.PartnerCostume;
					
					obj_SFXManager.homingLockOn = true;
					charNameY = 250;
					charY = 1200;
					ballAngle = 0;
					iconAngle = 360;
					ballScale = 0;
					
					charSpriteAlpha = 0;
					charSpriteX = 0;
				} else {
					finished = true;
				}
			}
		}
	#endregion
	
	#region //Change Char Costume
		if _costumeLength > 1 {
			if !switchCost && !confirmed && !checkUniversalMoves && !askGirly {
				if up_Key {
					switchCost = true;
					arrowUp = true;
					charY = 1200;
					charSpriteAlpha = 0;
					charSpriteX = 0;
					
					obj_SFXManager.homingLockOn = true;
					
					if !partner {
						if global.SelectedCostume > 0 {
							global.SelectedCostume--;
						} else {
							global.SelectedCostume = _costumeLength - 1;
						}
					} else {
						if global.SelectedPartCost > 0 {
							global.SelectedPartCost--;
						} else {
							global.SelectedPartCost = _costumeLength - 1;
						}
					}
				}
				
				if down_Key {
					switchCost = true;
					arrowDown = true;
					charY = 1200;
					charSpriteAlpha = 0;
					charSpriteX = 0;
					
					obj_SFXManager.homingLockOn = true;
					
					if !partner {
						if global.SelectedCostume < _costumeLength - 1 {
							global.SelectedCostume++;
						} else {
							global.SelectedCostume = 0;
						}
					} else {
						if global.SelectedPartCost < _costumeLength - 1 {
							global.SelectedPartCost++;
						} else {
							global.SelectedPartCost = 0;
						}
					}
				}
			}
		}
	#endregion
	
	#region //Check Extra Chars
		if !confirmed && !cancelled {
			if action1_Key {
				obj_SFXManager.menuPop = true;
				charNameY = 250;
				charY = 1200;
				ballAngle = 0;
				iconAngle = 360;
				ballScale = 0;
					
				charSpriteAlpha = 0;
				charSpriteX = 0;
				
				if !partner {
					if !global.ExtraChar {
						if global.SelectedPlayer > array_length(global.ExtraSelection) - 1 {
							global.SelectedPlayer = array_length(global.ExtraSelection) - 1;
						}
						
						if global.SelectedCostume > array_length(global.ExtraSelection[global.SelectedPlayer].costume) - 1 {
							global.SelectedCostume = array_length(global.ExtraSelection[global.SelectedPlayer].costume) - 1;
						}
					} else {
						if global.SelectedPlayer > array_length(global.PlayerSelection) - 1 {
							global.SelectedPlayer = array_length(global.PlayerSelection) - 1;
						}
						
						if global.SelectedCostume > array_length(global.PlayerSelection[global.SelectedPlayer].costume) - 1 {
							global.SelectedCostume = array_length(global.PlayerSelection[global.SelectedPlayer].costume) - 1;
						}
					}
					
					global.ExtraChar = !global.ExtraChar;
				} else {
					if !global.ExtraPart {
						if global.SelectedPartner > array_length(global.ExtraSelection) - 1 {
							global.SelectedPartner = array_length(global.ExtraSelection) - 1;
						}
						
						if global.SelectedPartCost > array_length(global.ExtraSelection[global.SelectedPartner].costume) - 1 {
							global.SelectedPartCost = array_length(global.ExtraSelection[global.SelectedPartner].costume) - 1;
						}
					} else {
						if global.SelectedPartner > array_length(global.PlayerSelection) - 1 {
							global.SelectedPartner = array_length(global.PlayerSelection) - 1;
						}
						
						if global.SelectedPartCost > array_length(global.PlayerSelection[global.SelectedPartner].costume) - 1 {
							global.SelectedPartCost = array_length(global.PlayerSelection[global.SelectedPartner].costume) - 1;
						}
					}
					
					global.ExtraPart = !global.ExtraPart;
				}
			}
		}
	#endregion
	
	#region	//Extra Shit
		whiteBallX = lerp(whiteBallX, whiteBallXBase + (-120 * _playerSel), 0.1);
		charX = lerp(charX, charBaseX + (-700 * _playerSel), 0.1);
		charSpriteAlpha = lerp(charSpriteAlpha, 1, 0.05);
		charSpriteX = lerp(charSpriteX, 50, 0.05);
		
		if changeChar {
			global.PlayerChar = global.SelectedPlayer;
			global.PlayerCostume = global.SelectedCostume;
			
			global.PartnerChar = global.SelectedPartner;
			global.PartnerCostume = global.SelectedPartCost;
		}
		
		if ballScale < 1.5 {
			ballScale += 0.075;
		}
		
		if otherBallScale < 1.6 {
			otherBallScale += 0.075;
		}
		
		if !global.SimplifyVFX {
			ballAngle -= 8;
		}
			
		iconAngle = lerp(iconAngle, 0, 0.1);
		charBoxY = lerp(charBoxY, 20, 0.1);
		
		if !global.SimplifyVFX {
			charNameX -= 1;
		}
		
		if charNameX <= -384 {
			charNameX = 384;
		}
	#endregion
} else {
	image_alpha = lerp(image_alpha, 0, 0.1);
	mainMenuAlpha = lerp(mainMenuAlpha, 1, 0.2);
	bottomShitY = lerp(bottomShitY, 732, 0.1);
	srSpikesX = -100;
	srSpikesNegaX = 868;
	ballScale = lerp(ballScale, 0, 0.06);
	otherBallScale = lerp(otherBallScale, 0, 0.1);
	charBoxY = lerp(charBoxY, -40, 0.1);
	charNameY = lerp(charNameY, -60, 0.1);
	charY = lerp(charY, 1200, 0.1);
	iconAngle = lerp(iconAngle, 360, 0.1);
	arrowAlpha = lerp(arrowAlpha, 0, 0.1);
	charSpriteX = lerp(charSpriteX, 0, 0.1);
	charSpriteAlpha = lerp(charSpriteAlpha, 0, 0.1);
	checkStatsX = lerp(checkStatsX, 0, 0.1);
	checkUniversalMovesX = lerp(checkUniversalMovesX, 0, 0.1);
	
	if ballScale <= 0.01 {
		global.PlayerID = global.PlayerSelection[global.PlayerChar].players.speedStage.main;
		global.SetPlayerID = global.PlayerSelection[global.PlayerChar].players.speedStage.main;
		
		global.PartnerID = global.PlayerSelection[global.PartnerChar].players.speedStage.main;
		global.SetPartnerID = global.PlayerSelection[global.PartnerChar].players.speedStage.main;
		
		global.SetExtraChar = global.ExtraChar;
		global.SetExtraPart = global.ExtraPart;
		
		room_goto(rm_FreeplayNewer);
	}
}

#region //BPM Animations
	/*if global.RealBPM > 0 {
		global.RealBPM -= delta_time / 1000000;
	} else {
		if !global.SimplifyVFX {
			nameScale = 1;
			arrowScale = 1.75;
			circleScale = 1.5;
			whiteCircleScale = 2;
			whiteBarScale = 1.25;
			iconScale = 0.25;
		}
		
		global.RealBPM = global.ConvertedBPM;
	}*/
	
	scr_BPMStep();
	
	if !global.SimplifyVFX {	
		if scr_GetMainBeat() < scr_GetBeatProg() {
			nameScale = 1;
			arrowScale = 1.75;
			circleScale = 1.5;
			whiteCircleScale = 2;
			whiteBarScale = 1.25;
			iconScale = 0.25;
		}
	}
	
	nameScale = lerp(nameScale, 0.9, 0.1);
	arrowScale = lerp(arrowScale, 1.25, 0.1);
	circleScale = lerp(circleScale, 1.25, 0.1);
	whiteCircleScale = lerp(whiteCircleScale, 1.5, 0.1);
	whiteBarScale = lerp(whiteBarScale, 1.13, 0.1);
	iconScale = lerp(iconScale, 0, 0.1);
#endregion

confirmedOpacity = lerp(confirmedOpacity, 0, 0.05);
charSpriteFrames += charSpriteAnim;

#region //Check if choices are over limits
	if !partner {
		if global.SelectedPlayer > _charLength - 1 {
			global.SelectedPlayer = _charLength - 1;
		}

		if global.SelectedCostume > _costumeLength - 1 {
			global.SelectedCostume = _costumeLength - 1;
		}
	} else {
		if global.SelectedPartner > _charLength - 1 {
			global.SelectedPartner = _charLength - 1;
		}

		if global.SelectedPartCost > _costumeLength - 1 {
			global.SelectedPartCost = _costumeLength - 1;
		}
	}
#endregion

var _gloChar = _charChecking[_playerSel].costume[_playerCost].idleSpr;
var _sprFrames = sprite_get_number(_gloChar);

if charSpriteFrames >= _sprFrames {
	charSpriteFrames = 0;
}

if checkStats or checkMoves {
	checkStatsX = lerp(checkStatsX, 670, 0.1);
} else {
	checkStatsX = lerp(checkStatsX, 0, 0.1);
}

if askGirly {
	askGirlyY = lerp(askGirlyY, 136, 0.1);
} else {
	askGirlyY = lerp(askGirlyY, 432, 0.1);
}

if charDisc && !askGirly {
	charDiscY = lerp(charDiscY, 136, 0.1);
} else {
	charDiscY = lerp(charDiscY, 432, 0.1);
}