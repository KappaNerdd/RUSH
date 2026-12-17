getCharacterControls();

#region //Extra Shits
	var _modeLength = array_length(mode) - 1;
	
	var _speedStageLength = array_length(global.speedStageData) - 1;
	var _speedLevelLength = array_length(scr_SStageCheck()) - 1;
	
	var _mindCheck = scr_SLevelCheck().mind;

	if speedStaging {
		global.MIND = _mindCheck;
	} else {
		global.MIND = false;
	}
	
	if global.S_StageSelected > _speedStageLength {
		global.S_StageSelected = _speedStageLength;
	}
	
	if global.SpeedSelected > _speedLevelLength {
		global.SpeedSelected = _speedLevelLength;
	}
	
	//var _actionStageLength = array_length(global.actionStageData) - 1;
	//var _actionLevelLength = array_length(global.actionStageData[global.A_StageSelected]) - 1;
#endregion

if !confirm {
	#region //Extra Animations
		//Extra Menu Shit
		menuX = lerp(menuX, 0, 0.15);
		menuY = lerp(menuY, 0, 0.15);
		
		//Sonic Rush Spikes
		srSpikesX = lerp(srSpikesX, 0, 0.15);
		
		//Back Text
		backTextAlpha = lerp(backTextAlpha, 1, 0.1);
		
		//Sonic Rush Boss Ball Thing
		if !speedStaging && !actionStage {
			menuBallX = lerp(menuBallX, 384, 0.1);
			menuBallY = lerp(menuBallY, 75, 0.1);
			menuBallAngle = lerp(menuBallAngle, modeChoice * -(360 / (_modeLength + 1)), 0.1);
		} else if speedStaging {
			if !speedLevel {
				menuBallX = lerp(menuBallX, 384, 0.1);
				menuBallY = lerp(menuBallY, 432 - 75, 0.1);
				menuBallAngle = lerp(menuBallAngle, global.S_StageSelected * -(360 / (_speedStageLength + 1)), 0.1);
				
				modeX = lerp(modeX, menuBallX, 0.1);
				modeY = lerp(modeY, menuBallY, 0.1);
				modeScale = lerp(modeScale, 1.5, 0.05);
				
				extraBottomY = lerp(extraBottomY, 0, 0.1);
			} else {
				menuBallAngle = lerp(menuBallAngle, global.SpeedSelected * -(360 / (_speedLevelLength)), 0.1);

				menuBallX = lerp(menuBallX, 75, 0.1);
				menuBallY = lerp(menuBallY, 216, 0.1);
				
				modeX = lerp(modeX, menuBallX, 0.1);
				modeY = lerp(modeY, menuBallY, 0.1);
				modeScale = lerp(modeScale, 1.5, 0.05);
				
				mode2X = lerp(mode2X, menuBallX, 0.1);
				mode2Y = lerp(mode2Y, menuBallY, 0.1);
				
				if levelChoice {
					extraBottomY = lerp(extraBottomY, 250, 0.1);
				} else {
					extraBottomY = lerp(extraBottomY, 0, 0.1);
				}
			}
		}
		
		//Level Chosen Box
		if levelChoice {
			levelScaleX = lerp(levelScaleX, 9, 0.15);
		} else {
			levelScaleX = lerp(levelScaleX, 0, 0.15);
		}
	#endregion
	
	if !instance_exists(obj_NewOptions) && !instance_exists(obj_Boombox) {
		#region //Move Options
			if left_Key or right_Key or up_Key or down_Key {
				moveTimer--;
			} else {
				moveTimer = 1;
			}
		
			if moveTimer <= 0 {
				moveTimer = moveFrames;
			
				#region //Pre-Stages
					if !speedStaging && !actionStage {
						if right_Key {
							obj_SFXManager.homingLockOn = true;
							nameAlpha = 0;
						
							if modeChoice < _modeLength {
								modeChoice++;
							} else {
								modeChoice = 0;
								menuBallAngle = 360 / (_modeLength + 1);
							}
						}
					
						if left_Key {
							obj_SFXManager.homingLockOn = true;
							nameAlpha = 0;
						
							if modeChoice > 0 {
								modeChoice--;
							} else {
								modeChoice = _modeLength;
								menuBallAngle = -360;
							}
						}
					} else
				#endregion
			
				#region //Speed Stages
					if speedStaging {
						if !speedLevel {
							if right_Key {
								obj_SFXManager.homingLockOn = true;
								nameAlpha = 0;
							
								if global.S_StageSelected < _speedStageLength {
									if global.SpeedSelected > array_length(global.speedStageData[global.S_StageSelected + 1]) - 1 {
										global.SpeedSelected = array_length(global.speedStageData[global.S_StageSelected + 1]) - 1;
									}
									
									global.S_StageSelected++;
								} else {
									if global.SpeedSelected > array_length(global.speedStageData[0]) - 1 {
										global.SpeedSelected = array_length(global.speedStageData[0]) - 1;
									}
									
									global.S_StageSelected = 0;
									menuBallAngle = 360 / (_speedStageLength + 1);
								}
							}
						
							if left_Key {
								obj_SFXManager.homingLockOn = true;
								nameAlpha = 0;
							
								if global.S_StageSelected > 0 {
									if global.SpeedSelected > array_length(global.speedStageData[global.S_StageSelected - 1]) - 1 {
										global.SpeedSelected = array_length(global.speedStageData[global.S_StageSelected - 1]) - 1;
									}
									
									global.S_StageSelected--;
								} else {
									if global.SpeedSelected > array_length(global.speedStageData[_speedStageLength]) - 1 {
										global.SpeedSelected = array_length(global.speedStageData[_speedStageLength]) - 1;
									}
									
									global.S_StageSelected = _speedStageLength;
									menuBallAngle = -360;
								}
							}
						} else {
							if !levelChoice {
								if down_Key or right_Key {
									obj_SFXManager.homingLockOn = true;
									nameAlpha = 0;
							
									if global.SpeedSelected < _speedLevelLength {
										global.SpeedSelected++;
									} else {
										global.SpeedSelected = 1;
										menuBallAngle = -(360 / (_speedLevelLength)) + (360 / (_speedLevelLength));
									}
								}
						
								if up_Key or left_Key {
									obj_SFXManager.homingLockOn = true;
									nameAlpha = 0;
							
									if global.SpeedSelected > 1 {
										global.SpeedSelected--;
									} else {
										global.SpeedSelected = _speedLevelLength;
										menuBallAngle = -360 - (360 / _speedLevelLength);
									}
								}
							}
						}
					} else
				#endregion
			
				#region //Action Stages
					if actionStage {
					
					}
				#endregion
			}
		#endregion
	
		#region //Confirm
			if jump_Key or pause_Key {
				#region //Pre-Stages
					if !speedStaging && !actionStage {
						if !mode[modeChoice].locked {
							switch(mode[modeChoice].name) {
								case "freeplay_Speed":
									nameAlpha = 0;
									speedStaging = true;
									modeX = menuBallX + lengthdir_x(111 + (extraScale / 0.1), menuBallAngle + ((360 / array_length(mode)) * modeChoice) - 90);
									modeY = menuBallY + lengthdir_y(111 + (extraScale / 0.1), menuBallAngle + ((360 / array_length(mode)) * modeChoice) - 90);
									obj_SFXManager.menuPop = true;
								break;
							
								case "freeplay_Action":
									nameAlpha = 0;
									actionStage = true;
									modeX = menuBallX + lengthdir_x(111 + (extraScale / 0.1), menuBallAngle + ((360 / array_length(mode)) * modeChoice) - 90);
									modeY = menuBallY + lengthdir_y(111 + (extraScale / 0.1), menuBallAngle + ((360 / array_length(mode)) * modeChoice) - 90);
									obj_SFXManager.menuPop = true;
								break;
							
								case "freeplay_ChooseChar2":
									changeChar = true;
									changeCharFrames = 38;
									confirm = true;
									charExtraY += 6;
									obj_SFXManager.funkinCheckpoint = true;
									set_song_ingame(noone, 60);
								break;
								
								case "title_Boombox":
									obj_SFXManager.clench = true;
									instance_create_depth(-1000, 0, 0, obj_Boombox);
									set_song_ingame(noone, 60);
								break;
								
								case "title_Options":
									obj_SFXManager.menuPop = true;
									instance_create_depth(-1000, 0, 0, obj_NewOptions);
								break;
								
								case "title_MainMenu":
									obj_SFXManager.UNDERTALEBombFly = true;
									confirm = true;
									cancelled = true;
									set_song_ingame(noone, 60);
								break;
							}
						} else {
							lock = true;
							obj_SFXManager.funkinLocked = true;
						}
					} else {
				#endregion
				
					//Stage Choices
					#region //Speed
						if speedStaging {
							if !speedLevel {
								if !scr_SStageCheck()[0].locked {
									speedLevel = true;
									obj_SFXManager.menuPop = true;
							
									mode2X = menuBallX + lengthdir_x(111 + (extraScale), menuBallAngle + ((360 / array_length(global.speedStageData)) * global.S_StageSelected) + 90);
									mode2Y = 241 + menuBallY + lengthdir_y(350 + (extraScale), menuBallAngle + ((360 / array_length(global.speedStageData)) * global.S_StageSelected) + 90);
							
									otherNameX = nameX;
									otherNameY = nameY;
									nameAlpha = 0;
								} else {
									obj_SFXManager.funkinLocked = true;
									lock = true;
								}
							} else {
								if !levelChoice {
									if !scr_SLevelCheck().locked {
										levelChoice = true;
										obj_SFXManager.menuPop = true;
									} else {
										obj_SFXManager.funkinLocked = true;
										lock = true;
									}
								} else {
									confirm = true;
									charExtraY -= 6;
									obj_SFXManager.funkinCheckpoint = true;
									set_song_ingame(noone, 60);
								}
							}
						}
					#endregion
					
					#region //Action
						
					#endregion
				}
			}
		#endregion
		
		#region //Boombox
			if levelChoice {
				if action1_Key {
					if scr_SLevelCheck().complete {
						obj_SFXManager.menuPop = true;
						
						if global.Jukebox < 2 {
							global.Jukebox++;
						} else {
							global.Jukebox = 0;
						}
					} else {
						obj_SFXManager.menuCancel = true;
					}
				}
				
				if !scr_SLevelCheck().complete {
					global.Jukebox = false;
				}
			}
		#endregion
	
		#region //Cancel
			if action_Key {
				obj_SFXManager.UNDERTALEBombFly = true;
			
				if !speedStaging && !actionStage {
					confirm = true;
					cancelled = true;
					set_song_ingame(noone, 60);
				} else {
					if speedStaging {
						if speedLevel {
							if levelChoice {
								levelChoice = false;
							} else {
								speedLevel = false;
								nameAlpha = 0;
							}
						} else {
							speedStaging = false;
							nameAlpha = 0;
						}
					} else if actionStage {
						if actionLevel {
							if levelChoice {
								levelChoice = false;
							} else {
								actionLevel = false;
								nameAlpha = 0;
							}
						} else {
							actionStage = false;
							nameAlpha = 0;
						}
					}
				}
			}
		#endregion
	}
} else {
	#region //Cancelling
		if cancelled {
			if cancelTimer > 0 {
				cancelTimer--;
				
				menuBallSpeed += charGrav * 3;
				menuBallAngle += menuBallSpeed;
			
				if cancelTimer <= 45 {
					menuX = lerp(menuX, 900, 0.1);
					menuY = lerp(menuY, -900, 0.1);
					
					nameX = lerp(nameX, 384, 0.1);
					nameY = lerp(nameY, -300, 0.1);
					
					menuBallX = lerp(menuBallX, 384, 0.1);
					menuBallY = lerp(menuBallY, -200, 0.1);
					
					char1X = lerp(char1X, -500, 0.05);
					char2X = lerp(char2X, 768 + 500, 0.05);
					
					srSpikesX = lerp(srSpikesX, -200, 0.15);
					backTextAlpha = lerp(backTextAlpha, 0, 0.1);
				}
			} else {
				global.BaseX = backTextX;
				global.BaseScale = extraScale;
				global.BaseSpikes = srSpikesFrames;
				
				menuX = lerp(menuX, 900, 0.1);
				menuY = lerp(menuY, -900, 0.1);
				
				nameX = lerp(nameX, 384, 0.1);
				nameY = lerp(nameY, -300, 0.1);
				
				menuBallX = lerp(menuBallX, 384, 0.1);
				menuBallY = lerp(menuBallY, -200, 0.1);
				
				char1X = lerp(char1X, -500, 0.05);
				char2X = lerp(char2X, 768 + 500, 0.05);
				
				srSpikesX = lerp(srSpikesX, -200, 0.15);
				backTextAlpha = lerp(backTextAlpha, 0, 0.1);
				
				menuBallSpeed += charGrav * 3;
				menuBallAngle += menuBallSpeed;
				
				room_goto(rm_MainMenuNew);
			}
		} else 
	#endregion	
		
	#region //Change Characters
		if changeChar {
			if changeCharTimer > 0 {
				changeCharTimer--;
				
				charExtraY -= charGrav * 1.5;
				char1Y -= charExtraY;
				char2Y -= charExtraY;
				
				changeCharFrames++;
				
				menuBallSpeed += charGrav * 3;
				menuBallAngle += menuBallSpeed;
				
				if changeCharTimer <= 45 {
					global.BaseX = backTextX;
					global.BaseScale = extraScale;
					global.BaseSpikes = srSpikesFrames;
					
					menuX = lerp(menuX, 900, 0.1);
					menuY = lerp(menuY, -900, 0.1);
					
					menuBallX = lerp(menuBallX, 384, 0.1);
					menuBallY = lerp(menuBallY, -200, 0.1);
					
					nameX = lerp(nameX, 384, 0.1);
					nameY = lerp(nameY, -300, 0.1);
					
					srSpikesX = lerp(srSpikesX, -200, 0.15);
					backTextAlpha = lerp(backTextAlpha, 0, 0.1);
					changeCharAlpha = lerp(changeCharAlpha, 1, 0.1);
				}
			} else {
				global.BaseX = backTextX;
				global.BaseScale = extraScale;
				global.BaseSpikes = srSpikesFrames;
				
				menuX = lerp(menuX, 900, 0.1);
				menuY = lerp(menuY, -900, 0.1);
				
				menuBallX = lerp(menuBallX, 384, 0.1);
				menuBallY = lerp(menuBallY, -200, 0.1);
				
				nameX = lerp(nameX, 384, 0.1);
				nameY = lerp(nameY, -300, 0.1);
				
				srSpikesX = lerp(srSpikesX, -200, 0.15);
				backTextAlpha = lerp(backTextAlpha, 0, 0.1);
				changeCharAlpha = lerp(changeCharAlpha, 0.35, 0.15);
				room_goto(rm_CharSelectNewer);
			}
		}
	#endregion
	
	#region //Go to Level
		if levelChoice {
			if confirmTimer > 0 {
				confirmTimer--;
				
				charExtraY += charGrav * 1.5;
				char1Y -= charExtraY;
				char2Y -= charExtraY;
				
				menuBallSpeed += charGrav * 3;
				menuBallAngle += menuBallSpeed;
				
				levelScaleX = lerp(levelScaleX, 0, 0.15);
				
				if confirmTimer <= 45 {
					menuX = lerp(menuX, 900, 0.1);
					menuY = lerp(menuY, -900, 0.1);
					
					menuBallX = lerp(menuBallX, -300, 0.1);
					menuBallY = lerp(menuBallY, -216, 0.1);
					
					modeX = lerp(modeX, menuBallX, 0.1);
					modeY = lerp(modeY, menuBallY, 0.1);
					
					mode2X = lerp(mode2X, menuBallX, 0.1);
					mode2Y = lerp(mode2Y, menuBallY, 0.1);
					
					nameX = lerp(nameX, -300, 0.1);
					nameY = lerp(nameY, -350, 0.1);
					
					otherNameX = lerp(otherNameX, -300, 0.1);
					otherNameY = lerp(otherNameY, -350, 0.1);
					
					srSpikesX = lerp(srSpikesX, -200, 0.15);
					backTextAlpha = lerp(backTextAlpha, 0, 0.1);
					
					if levelWhiteAlpha < 1 {
						levelWhiteAlpha += 0.05;
					}
				} else {
					//menuBallAngle = lerp(menuBallAngle, global.SpeedSelected * -(360 / (_speedLevelLength)), 0.1);

					menuBallX = lerp(menuBallX, 75, 0.1);
					menuBallY = lerp(menuBallY, 216, 0.1);
				
					modeX = lerp(modeX, menuBallX, 0.1);
					modeY = lerp(modeY, menuBallY, 0.1);
					modeScale = lerp(modeScale, 1.5, 0.05);
				
					mode2X = lerp(mode2X, menuBallX, 0.1);
					mode2Y = lerp(mode2Y, menuBallY, 0.1);
				
					if levelChoice {
						extraBottomY = lerp(extraBottomY, 250, 0.1);
					} else {
						extraBottomY = lerp(extraBottomY, 0, 0.1);
					}
				}
			} else {
				charExtraY += charGrav;
				char1Y -= charExtraY;
				char2Y -= charExtraY;
				
				menuBallSpeed += charGrav * 3;
				menuBallAngle += menuBallSpeed;
				
				menuX = lerp(menuX, 900, 0.1);
				menuY = lerp(menuY, -900, 0.1);
					
				menuBallX = lerp(menuBallX, -300, 0.1);
				menuBallY = lerp(menuBallY, -216, 0.1);
					
				modeX = lerp(modeX, menuBallX, 0.1);
				modeY = lerp(modeY, menuBallY, 0.1);
				
				mode2X = lerp(mode2X, menuBallX, 0.1);
				mode2Y = lerp(mode2Y, menuBallY, 0.1);
					
				nameX = lerp(nameX, -300, 0.1);
				nameY = lerp(nameY, -300, 0.1);
				
				otherNameX = lerp(otherNameX, -300, 0.1);
				otherNameY = lerp(otherNameY, -300, 0.1);
					
				srSpikesX = lerp(srSpikesX, -200, 0.15);
				backTextAlpha = lerp(backTextAlpha, 0, 0.1);
				
				levelWhiteAlpha = 1;
				
				if speedStaging {
					scr_SetPlayerIDs("s", "main");
					room_goto(scr_SLevelCheck().stage_RM);
					global.LevelForced = scr_SLevelCheck().levelForced;
				}
			}
		}
	#endregion
}

#region //Animations
	#region //Sonic Rush Spikes
		if !global.SimplifyVFX {
			srSpikesFrames++;
		}
		
		if srSpikesFrames >= 20 {
			srSpikesFrames = 0;
		}
	#endregion
	
	#region //BPM Shit
		extraScale = lerp(extraScale, 0, 0.15);
		scr_BPMStep();
		
		if scr_GetMainBeat() < scr_GetBeatProg() {
			if !global.SimplifyVFX {
				extraScale = 1;
			}
		}
	#endregion
	
	#region //Text Background
		if !global.SimplifyVFX {
			backTextX--;
			otherBackTextX++;
		
			if backTextX <= -384 {
				backTextX = baseTextX;
				otherBackTextX = otherBaseTextX;
			}
		}
	#endregion
	
	#region //Char Floating
		//Player
		char1XAlt = lengthdir_x(20, char1HAngle);
		char1HAngle += char1HSpeed;
		
		char1YAlt = lengthdir_y(20, char1VAngle);
		char1VAngle += char1VSpeed;
	
		char1Angle += ((char1RotSpeed) * sin(char1RotOff / 4));
		char1RotOff += char1RotSpeed;
		
		//Partner
		char2XAlt = lengthdir_x(20, char2HAngle);
		char2HAngle += char2HSpeed;
		
		char2YAlt = lengthdir_y(20, char2VAngle);
		char2VAngle += char2VSpeed;
		
		char2Angle += ((char2RotSpeed) * sin(char2RotOff / 4));
		char2RotOff += char2RotSpeed;
	#endregion
	
	#region //Character Movement
		if !cancelled {
			if !speedLevel && !actionLevel {
				char1X = lerp(char1X, 150, 0.05);
				char2X = lerp(char2X, 618, 0.05);
			} else if speedLevel {
				if !levelChoice {
					char1X = lerp(char1X, 400, 0.05);
					char2X = lerp(char2X, 618, 0.05);
				} else {
					char1X = lerp(char1X, 225, 0.05);
					char2X = lerp(char2X, 400, 0.05);
				}
			}
		}
	#endregion
	
	#region //Lock
		if lock {
			if lockFrames < 5 {
				if !global.SimplifyVFX {
					lockFrames += lockAnim;
				} else {
					lock = false;
					lockFrames = 0;
				}
			} else {
				lock = false;
				lockFrames = 0;
			}
		}
	#endregion
	
	#region //MIND & Rank Animations
		if !global.SimplifyVFX {
			mindFrames += mindAnim;
		}
		
		if mindFrames >= mindLimit {
			mindFrames = 0;
		}
		
		if !global.SimplifyVFX {
			rankFrames += rankAnim;
		}
		
		if rankFrames >= 60 {
			rankFrames = 0;
		}
	#endregion
	
	#region //Alpha Shit
		if speedStaging or actionStage {
			if !confirm {
				levelAlpha = lerp(levelAlpha, 0.45, 0.1);
			} else {
				if confirmTimer > 45 {
					levelAlpha = lerp(levelAlpha, 0.45, 0.1);
				} else {
					levelAlpha = lerp(levelAlpha, 0, 0.1);
				}
			}
		} else {
			levelAlpha = lerp(levelAlpha, 0, 0.1);
		}
	#endregion
	
	#region //Name Text
		nameAlpha = lerp(nameAlpha, 1, 0.075);
		
		if !speedStaging && !actionStage {
			nameX = lerp(nameX, 384, 0.075);
			nameY = lerp(nameY, 220, 0.075);
		} else if speedStaging {
			if !speedLevel {
				nameX = lerp(nameX, 384, 0.075);
				nameY = lerp(nameY, 432 - 220, 0.075);
			} else {
				nameX = lerp(nameX, 235, 0.075);
				nameY = lerp(nameY, 205, 0.075);
				
				otherNameX = lerp(otherNameX, 275, 0.075);
				otherNameY = lerp(otherNameY, 380, 0.075);
			}
		}
	#endregion
#endregion

#region //Debug Shit
	if jump_Key or pause_Key {
		if !speedLevel && speedStaging {
			
		}
	}
#endregion
