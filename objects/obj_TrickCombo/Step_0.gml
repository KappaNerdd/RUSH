//New Shit
if trickChar != noone && instance_exists(trickChar) {
	var _charTrick = trickChar.rushTrickCombo;

	if !completed && !died {
		charTrick = _charTrick;
	}

	#region //Completing Trick Combo
		if completed {
			textWhite = true;
		
			if completeSpinTimer > 0 {
				completeSpinTimer--;
				numberScale = scr_Approach(numberScale, 2, 0.25);
			} else {
				if changeAngle < 20 {
					changeAngle++;
				}
			
				if charTrick < iconLimit {
					if startIY[charTrick - 1] >= iconThreshY {
						if completeTimer > 0 {
							completeTimer--;
						} else {
							numberScale = scr_Approach(numberScale, 0, 0.25);
						
							if numberScale <= 0 {
								instance_destroy();
							}
						}
					}
				} else {
					if startIY[iconLimit - 1] >= iconThreshY {
						if completeTimer > 0 {
							completeTimer--;
						} else {
							numberScale = scr_Approach(numberScale, 0, 0.25);
						
							if numberScale <= 0 {
								instance_destroy();
							}
						}
					}
				}
			}
		} else
	#endregion

	#region //Killin' the Trick Combo
		{
			if died {
				if !global.DisableHUD {
					if !global.SimplifyVFX {
						if dyingTimer > 0 {
							dyingTimer--;
						} else {
							dyingTimer = 1;
							visible = !visible;
						}
					}
				}
	
				if diedTimer > 0 {
					diedTimer--;
				} else {
					instance_destroy();
				}
	
				addedY += 0.75;
				textY += addedY;
			} else {
				visible = !global.DisableHUD;
			}
		}
	#endregion

	#region //Actual Icon Positions
		for(var i = 0; i < iconLimit; i++) {
			var _posX = textX + lengthdir_x(50, iconAngle[i] - ((360 / iconLimit) * i) + 90);
			var _posY = textY + lengthdir_y(50, iconAngle[i] - ((360 / iconLimit) * i) + 90);
	
			if completeSpinTimer > 0 {
				#region //Move Icons into Position
					if charTrick >= i + 1 {
						startIX[i] = scr_Approach(startIX[i], _posX, 40);
						startIY[i] = scr_Approach(startIY[i], _posY, 4);
					}
				#endregion
			} else {
				if starComboTimer > 0 {
					starComboTimer--;
				} else {
					if !starCombo {
						starCombo = true;
						scr_PlaySound(snd_StarComboFin);
					}
				}
				
				#region //Angle Changing
					if iconAngle[i] < 420 + ((360 / iconLimit) * i) {
						iconAngle[i] += changeAngle;
					
						if charTrick >= i + 1 {
							startIX[i] = scr_Approach(startIX[i], _posX, 40);
							startIY[i] = scr_Approach(startIY[i], _posY, 40);
						}
					} else {
						if charTrick >= i + 1 {
							startIX[i] = scr_Approach(startIX[i], iconThreshX, 22);
							startIY[i] = scr_Approach(startIY[i], iconThreshY, 20.1);
						}
				
						if startIY[i] >= iconThreshY && !iconBoost[i] {
							if giveScore {
								scr_GivePoints(300 * (i + 1));
							}
					
							iconBoost[i] = true;
							scr_EnergyPlayer(10, trickChar, false);
						
							with(instance_create_depth(x, y, depth, obj_TrickSparkles)) {
								with(obj_NewTENSIONHUD) {
									other.baseX = iconX + random_range(-5, 5);
									other.baseY = iconY + random_range(-5, 5);
								}
							}
						}
					}
				#endregion
			}
	
			if charTrick >= iconLimit {
				#region //Icon Animations
					if iconFrames[i] < 4 {
						iconFrames[i] += iconAnim[i];
					} else {
						iconFrames[i] = 0;
					}
				#endregion
			}
	
			if died {
				startIY[i] += random_range(0.5, 5);
			}
		}
	#endregion

	#region //Icon Flash
		if !global.SimplifyVFX && !completed && !died && charTrick >= iconLimit {
			if iconWhiteTimer > 0 {
				iconWhiteTimer--;
			} else {
				iconWhiteTimer = 8;
				iconWhite = !iconWhite;
			}
		} else {
			iconWhite = false;
		}
	
		if textWhite {
			if textWhiteTimer > 0 {
				textWhiteTimer--;
			}
		}
	#endregion

	#region //Extra Shit
		if !died {
			extraTextY = scr_Approach(extraTextY, 0, 0.5);
		}
	#endregion
}

#region //Old Shit
	/*
	//Change Scale BS
	if !global.SimplifyVFX {
		if personalTrick >= 6 {
			iconFrames += iconAnim;
		
			if iconFrames >= 4 {
				iconFrames = 0;
			}
		} else {
			iconFrames = 0;
		}
	}

	//Check Icon Position
	if completeSpinTimer > 0 {
		startI1X = lerp(startI1X, textX - 15 + lengthdir_x(50, 150), 0.25);
		startI1Y = lerp(startI1Y, textY - 15 + lengthdir_y(50, 150), 0.25);
	}

	//Normal Bull
	if !completed && !died {
		if personalTrick < trickChar.rushTrickCombo {
			personalTrick = trickChar.rushTrickCombo;
		}
	
		if !global.SimplifyVFX && personalTrick >= 6 {
			if iconWhiteTimer > 0 {
				iconWhiteTimer--;
			} else {
				iconWhiteTimer = 6;
				iconWhite = !iconWhite;
			}
		} else {
			iconWhite = false;
		}
	}

	//Completing
	if !died {
		with(trickChar) {
			if rushTrickFinish or altFinish {
				other.completed = true;
			}
		}
	}

	var _iconY = 0.05;

	if completed {
		if completeSpinTimer > 0 {
			completeSpinTimer--;
		} else {
			if changeAngle < 15 {
				changeAngle += 1;
			}
		
			#region //Icon 1
				if icon1Angle > -120 {
					icon1Angle -= changeAngle;
		
					startI1X = textX - 15 + lengthdir_x(50, icon1Angle);
					startI1Y = textY - 15 + lengthdir_y(50, icon1Angle);
				} else if icon1Angle <= -120 {
					if startI1X > 8 {
						startI1X -= 15;
					}
				
					if startI1X <= 8 && !icon1Boost {
						if giveScore {
							scr_GivePoints(100);
						}
					
						icon1Boost = true;
					
						scr_EnergyPlayer(10, trickChar);
						
						if !trickChar.rushMode {
							obj_SFXManager.funkinFav = true;
						} else {
							obj_SFXManager.rushModeTrick = true;
						}
					}
		
					if startI1Y > 102 {
						startI1Y -= _iconY;
					}
				}
			#endregion
	
			#region //Icon 2
				if icon2Angle > -120 {
					icon2Angle -= changeAngle;
		
					startI2X = textX - 15 + lengthdir_x(50, icon2Angle);
					startI2Y = textY - 15 + lengthdir_y(50, icon2Angle);
				} else if icon2Angle <= -120 {
					if startI2X > 8 {
						startI2X -= 15;
					}
				
					if startI2X <= 8 && !icon2Boost {
						if giveScore {
							scr_GivePoints(200);
						}
					
						icon2Boost = true;
						
						scr_EnergyPlayer(10, trickChar);
						
						if !trickChar.rushMode {
							obj_SFXManager.funkinFav = true;
						} else {
							obj_SFXManager.rushModeTrick = true;
						}
					}
		
					if startI2Y > 102 {
						startI2Y -= _iconY;
					}
				}
			#endregion
	
			#region //Icon 3
				if personalTrick >= 3 {
					if icon3Angle > -120 {
						icon3Angle -= changeAngle;
		
						startI3X = textX - 15 + lengthdir_x(50, icon3Angle);
						startI3Y = textY - 15 + lengthdir_y(50, icon3Angle);
					} else if icon3Angle <= -120 {
						if startI3X > 8 {
							startI3X -= 15;
						}
					
						if startI3X <= 8 && !icon3Boost {
							if giveScore {
								scr_GivePoints(400);
							}
						
							icon3Boost = true;
						
							scr_EnergyPlayer(10, trickChar);
						
							if !trickChar.rushMode {
								obj_SFXManager.funkinFav = true;
							} else {
								obj_SFXManager.rushModeTrick = true;
							}
						}
		
						if startI3Y > 102 {
							startI3Y -= _iconY;
						}
					}
				}
			#endregion
	
			#region //Icon 4
				if personalTrick >= 4 {
					if icon4Angle > -120 {
						icon4Angle -= changeAngle;
		
						startI4X = textX - 15 + lengthdir_x(50, icon4Angle);
						startI4Y = textY - 15 + lengthdir_y(50, icon4Angle);
					} else if icon4Angle <= -120 {
						if startI4X > 8 {
							startI4X -= 15;
						}
					
						if startI4X <= 8 && !icon4Boost {
							if giveScore {
								scr_GivePoints(800);
							}
						
							icon4Boost = true;
						
							scr_EnergyPlayer(10, trickChar);
						
							if !trickChar.rushMode {
								obj_SFXManager.funkinFav = true;
							} else {
								obj_SFXManager.rushModeTrick = true;
							}
						}
		
						if startI4Y > 102 {
							startI4Y -= _iconY;
						}
					}
				}
			#endregion
	
			#region //Icon 5
				if personalTrick >= 5 {
					if icon5Angle > -120 {
						icon5Angle -= changeAngle;
		
						startI5X = textX - 15 + lengthdir_x(50, icon5Angle);
						startI5Y = textY - 15 + lengthdir_y(50, icon5Angle);
					} else if icon5Angle <= -120 {
						if startI5X > 8 {
							startI5X -= 15;
						}
					
						if startI5X <= 8 && !icon5Boost {
							if giveScore {
								scr_GivePoints(1600);
							}
						
							icon5Boost = true;
						
							scr_EnergyPlayer(10, trickChar);
						
							if !trickChar.rushMode {
								obj_SFXManager.funkinFav = true;
							} else {
								obj_SFXManager.rushModeTrick = true;
							}
						}
		
						if startI5Y > 102 {
							startI5Y -= _iconY;
						}
					}
				}
			#endregion
	
			#region //Icon 6
				if personalTrick >= 6 {
					if icon6Angle > -120 {
						icon6Angle -= changeAngle;
		
						startI6X = textX - 15 + lengthdir_x(50, icon6Angle);
						startI6Y = textY - 15 + lengthdir_y(50, icon6Angle);
					} else if icon6Angle <= -120 {
						if startI6X > 8 {
							startI6X -= 15;
						}
					
						if startI6X <= 8 && !icon6Boost {
							if giveScore {
								scr_GivePoints(3200);
							}
						
							icon6Boost = true;
						
							scr_EnergyPlayer(10, trickChar);
						
							if !trickChar.rushMode {
								obj_SFXManager.funkinFav = true;
							} else {
								obj_SFXManager.rushModeTrick = true;
							}
						}
		
						if startI6Y > 102 {
							startI6Y -= _iconY;
						}
					}
				}
			#endregion
		}
	
		if personalTrick == 1 {
			if startI1X <= 8 {
				if completeTimer > 0 {
					completeTimer -= 1;
				}
			}
		} else 
	
		if personalTrick == 2 {
			if startI2X <= 8 {
				if completeTimer > 0 {
					completeTimer -= 1;
				}
			}
		} else 
	
		if personalTrick == 3 {
			if startI3X <= 8 {
				if completeTimer > 0 {
					completeTimer -= 1;
				}
			}
		} else 
	
		if personalTrick == 4 {
			if startI4X <= 8 {
				if completeTimer > 0 {
					completeTimer -= 1;
				}
			}
		} else 
	
		if personalTrick == 5 {
			if startI5X <= 8 {
				if completeTimer > 0 {
					completeTimer -= 1;
				}
			}
		} else 
	
		if personalTrick >= 6 {
			if startI6X <= 8 {
				if completeTimer > 0 {
					completeTimer -= 1;
				}
			}
		}
	
		if completeTimer <= 0 {
			numberScale = lerp(numberScale, 0, 0.1);
		}
	
		if numberScale <= 0 {
			instance_destroy();
		}
	}


	//Dying
	if !completed {
		with(obj_Player) {
			if !rampRing {
				other.died = true;
			}
		}
	
		numberScale = lerp(numberScale, 2, 0.1);
	}

	if died {
		if !global.DisableHUD {
			if !global.SimplifyVFX {
				dyingTimer -= 1;
		
				if dyingTimer <= 0 {
					dyingTimer = 1;
			
					visible = !visible;
				}
			}
		}
	
		diedTimer -= 1;
	
		if diedTimer <= 0 {
			instance_destroy();
		}
	
		addedY += 0.5;
	
		textY += addedY;
	
		startI1Y += random_range(0.5, 5);
		startI2Y += random_range(0.5, 5);
		startI3Y += random_range(0.5, 5);
		startI4Y += random_range(0.5, 5);
		startI5Y += random_range(0.5, 5);
		startI6Y += random_range(0.5, 5);
	} else {
		visible = !global.DisableHUD;
	}*/
#endregion