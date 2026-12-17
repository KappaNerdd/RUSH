///-----Speed-Break Mode-----///
function scr_SpeedBreakCreate() {
	speedBreak = false;
	speedBreakTimer = 2;
	speedBreakFrames = 180;
	
	stopSpeedTimer = 10;
	stopSpeedFrames = 10;
}

function scr_SpeedBreakStep() {
	if abs(vel) >= max_Speed && !speedBreak {
		if speedBreakTimer > 0 {
			speedBreakTimer--;
		} else {
			if ground {
				scr_StopCamMove();
				scr_ControllerRumble();
				speedBreak = true;
			
				if vel > 0 {
					vel += 2;
				} else if vel < 0 {
					vel -= 2;
				}
			
				if sonicRush {
					obj_SFXManager.breakSonic = true;
				} else if blazeRush {
					obj_SFXManager.breakBlaze = true;
				}
			}
		}
	} else if abs(vel) < max_Speed && !speedBreak && ground && !stomping && !stomped {
		speedBreakTimer = speedBreakFrames;
	}

	if abs(vel) < max_Speed / 1.5 && ground && !stomping && !stomped && speedBreak {
		if stopSpeedTimer > 0 {
			stopSpeedTimer--;
		} else {
			speedBreak = false;
			speedBreakTimer = speedBreakFrames;
			
			if boost {
				boost = false;
			}
			
			obj_SFXManager.UNDERTALEBombFly = true;
		}
	}
	
	if !speedBreak && !boost {
		stopSpeedTimer = stopSpeedFrames;
	}
}


///-----Boost-----///
function scr_BoostCreate() {
	initiateBoost = false;
	boost = false;
	airBoost = false;
	airBoosting = false;
	boostEnergy = 0;
	maxBoostEnergy = 300;
	
	boostBarTimer = 0;
	boostBarFrames = 10;
	
	stealBoost = false;
	boostStealer = 0;
	normalBoostSteal = 1;
	omegaBoostSteal = 200;
	
	camShakeTimer = 0;
	camShakeFrames = 45;
}

function scr_BoostingStep() {
	#region //Extras
		//Check if you CAN boost & Direciton check
		var _willBoost = !playerHurt && !instance_exists(obj_CutsceneParent) && can_MoveFULL && !airBoost && !global.Death && boostEnergy > 0 && !prepare;
		var _boostPower = boost_Speed;
		
		//Power TENSION boost if certain conditions are met
		if boostChargeTimer <= 0 or rushMode {
			_boostPower = ceil(boost_Speed * 1.1);
		}
		
		//Make sure your TENSION Meter can't go below 0
		if boostEnergy <= 0 {
			boostEnergy = 0;
		}
	
		//Restart Air-Boost when hitting the ground
		if ground {
			airBoost = false;
		}
		
		//Immediately turn off the "Initiate Boost" variable
		if initiateBoost {
			initiateBoost = false;
		}
	#endregion
	
	#region //Activate Boost
		if action1_Key && _willBoost {
			boost = true;
			initiateBoost = true;
			speedBreak = true;
			slowSkid = false;
			stomped = false;
			scr_BoostShake();
			scr_StopCamMove();
		
			if ducking {
				sliding = true;
				ducking = false;
			}
		
			if down_Key && ground && !railGrind && abs(vel) < normalAcc {
				sliding = true;
			}
		
			if !ground && !airBoost {
				yspd = 0;
				airBoost = true;
				gravTimer = 7;
				event_user(4);
				image_index = 0;
			
				if !rushMode {
					scr_EnergyPlayer(-25, self);
				}
			
				scr_ResetAirTricks();
			}
		
			if !rushMode && ground {
				scr_EnergyPlayer(-10, self);
			}
		
			if !left_Key && !right_Key {
				if leftFacer {
					if face_Left {
						if vel > -_boostPower {
							vel = -_boostPower;
						}

						scr_RushBoostBreakVFX(-40);
					} else {
						if vel < _boostPower {
							vel = _boostPower;
						}
				
						scr_RushBoostBreakVFX(40);
					}
				} else {
					if visXScale == -1 {
						if vel > -_boostPower {
							vel = -_boostPower;
						}
				
						scr_RushBoostBreakVFX(-40);
					} else {
						if vel < _boostPower {
							vel = _boostPower;
						}
				
						scr_RushBoostBreakVFX(40);
					}
				}
			} else if left_Key {
				if vel > -_boostPower {
					vel = -_boostPower;
				}

				scr_RushBoostBreakVFX(-40);
			} else if right_Key {
				if vel < _boostPower {
					vel = _boostPower;
				}
				
				scr_RushBoostBreakVFX(40);
			} else if right_Key && left_Key {
				if leftFacer {
					if face_Left {
						if vel > -_boostPower {
							vel = -_boostPower;
						}
				
						scr_RushBoostBreakVFX(-40);
					} else {
						if vel < _boostPower {
							vel = _boostPower;
						}
				
						scr_RushBoostBreakVFX(40);
					}
				} else {
					if visXScale == -1 {
						if vel > -_boostPower {
							vel = -_boostPower;
						}
				
						scr_RushBoostBreakVFX(-40);
					} else {
						if vel < _boostPower {
							vel = _boostPower;
						}
				
						scr_RushBoostBreakVFX(40);
					}
				}
			}
		
			if sonicRush {
				obj_SFXManager.sonicRush = true;
			} else if blazeRush {
				obj_SFXManager.blazeRush = true;
			}
		}
	#endregion
	
	#region //Keep Boost
		if boost && action1_Key_Held && boostEnergy > 0 && can_MoveFULL && !global.Death {
			if !speedBreak {
				speedBreak = true;
			}
		
			if camShakeTimer > 0 {
				camShakeTimer--;
				scr_ControllerRumble(0.5);
				scr_ScreenShake(0.75);
			}
		
			if !rushMode {
				if boostBarTimer > 0 {
					boostBarTimer--;
				} else {
					boostBarTimer = boostBarFrames;
					scr_EnergyPlayer(-5, self);
				}
			}
		} else if !action1_Key_Held or boostEnergy <= 0 {
			boost = false;
		
			if vel > 0 {
				if vel == _boostPower {
					vel = full_Speed;
				}
			} else if vel < 0 {
				if vel == -_boostPower {
					vel = -full_Speed;
				}
			}
		}
		
		//Make more check
		if !boost {
			boostBarTimer = boostBarFrames;
			camShakeTimer = camShakeFrames;
			acc = normalAcc;
		} else {
			acc = normalAcc * 3;
		}
	#endregion
}


///-----Freestyle-Tricks-----///
function scr_AirTricksCreate() {
	scr_RailTricksCreate();
	
	trickSprs = noone;
	
	upLaunch = false;
	sideLaunch = false;
	rainbowLaunch = false;
	
	rampRing = false;

	beforeTrick = false;
	
	preTrickTimer = 0;
	preTrickFrames = 3;
	
	didTrick = false;
	trick = false;
	altTrick = false;
	altTrickTimer = 0;
	altTrickFrames = 10;
	
	trickWait = 0;
	trickTimer = 30;

	rightTrick = false;
	leftTrick = false;
	sideTrickTimer = 0;
	sideTrickFrames = 10;

	upTrick = false;
	upTrickTimer = 0;
	upTrickFrames = 20;
	
	backTrick = false;
	backTrickTimer = 0;
	backTrickFrames = 10;
	
	rushTrick = false;
	randomTrick = 0;
	
	rushTrickTimer = 0;
	rushTrickFrames = 20;
	
	rushTrickFinish = false;
	rushTrickFinishTimer = 0;
	rushTrickFinishFrames = 1;
	
	getScore = false;
	rushTrickScore = 0;
	
	altFinish = false;
	
	rushTrickCombo = 0;
	
	trickSparkleTimer = 0;
	trickSparkleFrames = 4;
}

function scr_AirTricksStep() {
	#region //Rail-Tricking
		scr_RailTricksStep();
	#endregion
	
	#region //Trick Timers
		if trickWait > 0 {
			trickWait--;
		}
	
		if trick or altTrick {
			if altTrickTimer > 0 {
				altTrickTimer--;
			}
		}
	
		if rushTrickTimer > 0 {
			rushTrickTimer--;
		}
		
		if rampRing {
			if trickSparkleTimer > 0 {
				trickSparkleTimer--;
			} else {
				trickSparkleTimer = irandom(trickSparkleFrames);
				
				if global.Particles {
					with(instance_create_depth(x + random_range(-15, 15), y - 16 + random_range(-20, 20), depth - 2, obj_RushSparkles)) {
						image_blend = make_color_rgb(other.charR, other.charG, other.charB);
					}
				}
			}
		} else {
			trickSparkleTimer = trickSparkleFrames;
		}
	#endregion
	
	#region //Remove the Trick Combo if you get launched by something you've already been launched from
		if !getScore {
			scr_TrickCombo("die");
		}
	#endregion
	
	#region //Do things when you're no longer able to trick
		if !rampRing {
			rushTrick = false;
			rushTrickTimer = 0;
			altFinish = false;
	
			rushTrickFinish = false;
			rushTrickFinishTimer = 0;
			rushTrickFinishFrames = 1;
	
			rushTrickCombo = 0;
		
			randomTrick = -1;
		
			rushTrickBuffered = false;
			rushTrickBufferTimer = 0;
		
			rushTrickFinaleBuffered = false;
			rushTrickFinaleBufferTimer = 0;
		} else
	#endregion
	
	//Be able to trick
	{
		#region //Button Buffering
			if jump_Key {
				if !place_meeting(x, y, obj_RailTrickColl) && !place_meeting(x, y + 10, obj_Ramp) {
					rushTrickBufferTimer = rushTrickTime;
				}
			}
	
			if rushTrickBufferTimer > 0 {
				rushTrickBufferTimer--;
				rushTrickBuffered = true;
			} else {
				rushTrickBuffered = false;
			}
	
			if action_Key {
				rushTrickBufferTimer = 0;
				rushTrickBuffered = false;
				rushTrickFinaleBufferTimer = rushTrickTime;
			}
	
			if rushTrickFinaleBufferTimer > 0 {
				rushTrickFinaleBufferTimer--;
				rushTrickFinaleBuffered = true;
			} else {
				rushTrickFinaleBuffered = false;
			}
		#endregion
		
		#region //Normal Tricks
			if rushTrickBuffered && rushTrickTimer == 0 && !rushTrickFinish
			&& !place_meeting(x, y + 5, obj_RailTrickColl) && !place_meeting(x, y + 5, obj_Ramp) {
				rushTrick = true;
				didTrick = true;
				leftTrick = false;
				rightTrick = false;
				upTrick = false;
				backTrick = false;
				altFinish = false;
				rushTrickTimer = rushTrickFrames;
				image_index = 0;
				scr_ControllerRumble();
				scr_TrickCombo();
			
				if randomTrick < 2 {
					randomTrick++;
				} else {
					randomTrick = 0;
				}
			
				if rushTrickCombo <= 1 {
					if getScore {
						scr_GivePoints(200);
					}
				} else {
					if getScore {
						scr_GivePoints(100 * rushTrickCombo);
					}
				}
				
				if sonicRush {
					obj_SFXManager.sonicRushTrick = true;
				} else if blazeRush {
					obj_SFXManager.blazeRushTrick = true;
				}
			
				if rushMode {
					obj_SFXManager.rushModeTrick = true;
					rushModeTimer = rushModeFrames;
				}
			
				if getScore {
					obj_SFXManager.crowd = true;
					
					if instance_exists(obj_StageTrackerSpeed) {
						scr_EnergyPlayer(10, self);
					} else {
						scr_EnergyPlayer(25, self);
					}
				} else {
					if instance_exists(obj_StageTrackerSpeed) {
						scr_EnergyPlayer(5, self);
					} else {
						scr_EnergyPlayer(10, self);
					}
				}
			
				if altFinish {
					altFinish = false;
					rushTrickCombo = 0;
				}
			
				if rushTrickCombo < 1 {
					if getScore && instance_exists(obj_StageTrackerSpeed) {
						var _depth = 0;
					
						if instance_exists(obj_TrickCombo) {
							_depth = instance_number(obj_TrickCombo);
						}
						
						with(instance_create_depth(-1000000, 0, -_depth, obj_TrickCombo)) {
							trickChar = other.id;
						}
						
						scr_PlaySound(snd_StarComboTrick);
					}
				
					rushTrickCombo = 1;
				} else {
					rushTrickCombo++;
					
					if getScore {
						if instance_exists(obj_TrickCombo) {
							scr_PlaySound(snd_StarComboTrick);
						}
					}
				}
			
				if global.Particles {
					var _particles = irandom(5);
					
					if !getScore {
						_particles = 0;
					}
				
					scr_RushTrickVFX(3 + _particles);
					scr_RushTrickConfetti(10 + _particles);
				}
			}
		#endregion
		
		#region //Trick Finisher
			if rushTrickCombo >= 2 or didTrick {
				if rushTrickFinaleBuffered && !rushTrickFinish && rushTrickTimer <= 0 {
					rushTrick = true;
					rushTrickFinish = true;
					altFinish = false;
					leftTrick = false;
					rightTrick = false;
					upTrick = false;
					backTrick = false;
					image_index = 0;
					scr_ControllerRumble(0.25);
					scr_TrickCombo("complete");
				
					if rushTrickCombo > 0 {
						rushTrickCombo++;
					}
					
					if sonicRush {
						obj_SFXManager.sonicRushTrick = true;
					} else if blazeRush {
						obj_SFXManager.blazeRushTrick = true;
					}
			
					if rushMode {
						obj_SFXManager.rushModeTrick = true;
						rushModeTimer = rushModeFrames;
					}
				
					if getScore {
						obj_SFXManager.crowdComplete = true;
						scr_RushCatType();
						
						if instance_exists(obj_StageTrackerSpeed) {
							scr_EnergyPlayer(20, self);
						} else {
							scr_EnergyPlayer(40, self);
						}
						
						scr_GivePoints(500 * rushTrickCombo);
					} else {
						if instance_exists(obj_StageTrackerSpeed) {
							scr_EnergyPlayer(10, self);
						} else {
							scr_EnergyPlayer(20, self);
						}
					}
				
					if global.Particles {
						var _particles = irandom(5);
						
						if !getScore {
							_particles = 0;
						} else {
							scr_RushTrickFinaleVFX();
						}
					
						scr_RushTrickVFX(7 + _particles);
						scr_RushTrickConfetti(15 + _particles);
					}
					
					rushTrickCombo = 0;
				}
			}
		
			if rushTrickFinish {
				if rushTrickFinishTimer > 0 {
					rushTrickFinishTimer--;
				} else {
					rushTrickFinishTimer = -1;
				}
			} else {
				rushTrickFinishTimer = rushTrickFinishFrames;
			}
		#endregion
		
		#region //Up Trick
			if rampRing && altTrickTimer <= 0 && trickWait <= 0 && beforeTrick && !trick && !railGrind && !ground
			&& up_Key && action2_Key {
				trick = true;
				upTrick = true;
				altFinish = true;
				rushTrick = false;
				leftTrick = false;
				rightTrick = false;
				backTrick = false;
				altTrickTimer = altTrickFrames;
				preTrickTimer = preTrickFrames;
				rushTrickBufferTimer = 0;
				rushTrickFinaleBufferTimer = 0;
				noMoveTimer = 10;
				image_index = 0;
				scr_ControllerRumble();
				scr_TrickCombo("complete");
			
				if gravTimer > 15 {
					gravTimer = 15;
				}
			
				if sonicRush {
					obj_SFXManager.sonicRushDirTrick = true;
				} else if blazeRush {
					if object_index != obj_LuciferSpeed {
						obj_SFXManager.blazeRushTrick = true;
					} else {
						obj_SFXManager.blazeRushDirTrick = true;
						scr_LuciBurstGlide(x, y + 5, 0, false, false);
					}
				}
			
				if !rushTrickFinish && rushTrickCombo > 0 {
					rushTrickCombo++;
				}
			
				if rushTrickFinish {
					rushTrickFinish = false;
				}
				
				if getScore {
					scr_GivePoints(400 * rushTrickCombo);
				}
			
				if left_Key or right_Key {
					if !speedBreak {
						if left_Key && vel > -full_Speed {
							vel = -full_Speed / 2;
						} else if right_Key && vel < full_Speed {
							vel = full_Speed / 2;
						}
					} else {
						if left_Key && vel > -full_Speed {
							vel = -full_Speed;
						} else if right_Key && vel < full_Speed {
							vel = full_Speed;
						}
					}
				} else {
					vel = 0;
				}
				
				yspd = upTrickBoost;
				afterRailJumpTimer = 0;
				rushTrickCombo = 0;
			}
		#endregion
		
		#region //Left Trick
			if rampRing && altTrickTimer <= 0 && trickWait <= 0 && beforeTrick && !altTrick && !railGrind && !ground
			&& left_Key && !up_Key && action2_Key {
				altTrick = true;
				leftTrick = true;
				altFinish = true;
				rushTrick = false;
				backTrick = false;
				rightTrick = false;
				upTrick = false;
				altTrickTimer = altTrickFrames;
				preTrickTimer = preTrickFrames;
				rushTrickBufferTimer = 0;
				rushTrickFinaleBufferTimer = 0;
				noMoveTimer = 0;
				image_index = 0;
				scr_ControllerRumble();
				scr_TrickCombo("complete");
			
				if gravTimer > 15 {
					gravTimer = 15;
				}
				
				if sonicRush {
					obj_SFXManager.sonicRushDirTrick = true;
				} else if blazeRush {
					if object_index != obj_LuciferSpeed {
						obj_SFXManager.blazeRushTrick = true;
					} else {
						obj_SFXManager.blazeRushDirTrick2 = true;
						scr_LuciBurstGlide(x, y + 5, 90, false, false);
					}
				}
			
				if !rushTrickFinish && rushTrickCombo > 0 {
					rushTrickCombo++;
				}
			
				if rushTrickFinish {
					rushTrickFinish = false;
				}
				
				if getScore {
					scr_GivePoints(400 * rushTrickCombo);
				}
			
				if vel > -full_Speed {
					vel = -fullTrickBoost;
				}
				
				yspd = 0;
				afterRailJumpTimer = 0;
				rushTrickCombo = 0;
			}
		#endregion
		
		#region //Right Trick
			if rampRing && altTrickTimer <= 0 && trickWait <= 0 && beforeTrick && !altTrick && !railGrind && !ground
			&& right_Key && !up_Key && action2_Key {
				altTrick = true;
				rightTrick = true;
				altFinish = true;
				rushTrick = false;
				leftTrick = false;
				backTrick = false;
				upTrick = false;
				altTrickTimer = altTrickFrames;
				preTrickTimer = preTrickFrames;
				rushTrickBufferTimer = 0;
				rushTrickFinaleBufferTimer = 0;
				noMoveTimer = 0;
				image_index = 0;
				scr_ControllerRumble();
				scr_TrickCombo("complete");
			
				if gravTimer > 15 {
					gravTimer = 15;
				}
			
				if sonicRush {
					obj_SFXManager.sonicRushDirTrick = true;
				} else if blazeRush {
					if object_index != obj_LuciferSpeed {
						obj_SFXManager.blazeRushTrick = true;
					} else {
						obj_SFXManager.blazeRushDirTrick2 = true;
						scr_LuciBurstGlide(x, y + 5, -90, false, false);
					}
				}
			
				if !rushTrickFinish && rushTrickCombo > 0 {
					rushTrickCombo++;
				}
			
				if rushTrickFinish {
					rushTrickFinish = false;
				}
				
				if getScore {
					scr_GivePoints(400 * rushTrickCombo);
				}
			
				if vel < full_Speed {
					vel = fullTrickBoost;
				}
				
				yspd = 0;
				afterRailJumpTimer = 0;
				rushTrickCombo = 0;
			}
		#endregion
		
		#region //Back Trick
			if rampRing && altTrickTimer <= 0 && trickWait <= 0 && beforeTrick && !altTrick && !railGrind && !ground 
			&& (!right_Key && !left_Key && !up_Key && action2_Key) {
				altTrick = true;
				backTrick = true;
				altFinish = true;
				rushTrick = false;
				leftTrick = false;
				rightTrick = false;
				upTrick = false;
				altTrickTimer = altTrickFrames;
				preTrickTimer = preTrickFrames;
				rushTrickBufferTimer = 0;
				rushTrickFinaleBufferTimer = 0;
				noMoveTimer = 0;
				image_index = 0;
				scr_ControllerRumble();
				scr_TrickCombo("complete");
			
				if gravTimer > 15 {
					gravTimer = 15;
				}
			
				if sonicRush {
					obj_SFXManager.sonicRushDirTrick = true;
				} else if blazeRush {
					obj_SFXManager.blazeRushTrick = true;
				}
			
				if !rushTrickFinish && rushTrickCombo > 0 {
					rushTrickCombo++;
				}
			
				if rushTrickFinish {
					rushTrickFinish = false;
				}
				
				if getScore {
					scr_GivePoints(400 * rushTrickCombo);
				}
			
				if !leftFacer {
					vel = -backTrickBoost * 1.25 * visXScale;
				} else {
					if !face_Left {
						vel = -backTrickBoost * 1.25;
					} else {
						vel = backTrickBoost * 1.25;
					}
				}
			
				yspd = backTrickUpBoost * 1.25;
				afterRailJumpTimer = 0;
				rushTrickCombo = 0;
			}
		#endregion
		
		#region //Pause player for a bit
			if trick or altTrick {
				if preTrickTimer > 0 {
					preTrickTimer--;
					can_MoveFULL = false;
				} else {
					can_MoveFULL = true;
				}
			} else {
				if preTrickTimer != preTrickFrames {
					can_MoveFULL = true;
					preTrickTimer = preTrickFrames;
				}
			}
		#endregion
		
		#region //Extra Trick Timers
			//Side Tricks
			if leftTrick or rightTrick {
				if sideTrickTimer > 0 {
					yspd = 0;
					sideTrickTimer--;
				}
			} else {
				sideTrickTimer = sideTrickFrames;
			}
		
			//Up Tricks
			if upTrick && upTrickTimer > 0 {
				upTrickTimer--;
			}
		
			if !upTrick {
				upTrickTimer = upTrickFrames;
			}
		#endregion
	}
	
	//Lose Trick Score
	if getScore && !rampRing {
		getScore = false;
	}
	
	//If any of these happen, reset tricks
	if (trick or altTrick or rushTrick or rampRing or afterRailJump)
	&& (ground or stomping or wallJump or playerHurt or global.Death) {
		scr_ResetAirTricks();
	}
}

function scr_ResetAirTricks() {
	upLaunch = false;
	sideLaunch = false;
	rainbowLaunch = false;
	getScore = false;
	
	rampRing = false;
	afterRailJump = false;
	
	didTrick = false;
	beforeTrick = false;
	trick = false;
	altTrick = false;
	leftTrick = false;
	backTrick = false;
	rightTrick = false;
	upTrick = false;
	
	rushTrick = false;
	rushTrickFinish = false;
	
	altFinish = false;
	altTrickTimer = altTrickFrames;
	preTrickTimer = preTrickFrames;
	
	rushTrickBufferTimer = 0;
	rushTrickFinaleBufferTimer = 0;
	
	rushTrickCombo = 0;
	rushTrickTimer = 0;
	sideTrickTimer = sideTrickFrames;
	preTrickTimer = preTrickFrames;
	altTrickTimer = 0;
	trickWait = 0;
	
	can_MoveFULL = true;
	scr_TrickCombo("die");
}


///-----Rail-Tricks-----///
function scr_RailTricksCreate() {
	railTrickUno = false;
	railTrickDos = false;
	railTrickTres = false;
	
	railTrickBuffered = false;
	railTrickBufferTimer = 0;
	railTrickBufferFrames = 20;
	
	railTrickTimer = 0;
	railTrickFrames = 25;
}

function scr_RailTricksStep() {
	#region //Timer
		if railTrickTimer > 0 {
			railTrickTimer--;
		}
	#endregion
	
	if railGrind {
		#region //Button Buffering
			if action2_Key {
				railTrickBufferTimer = railTrickBufferFrames;
			}
		
			if railTrickBufferTimer > 0 {
				railTrickBufferTimer--;
				railTrickBuffered = true;
			} else {
				railTrickBuffered = false;
			}
		#endregion
		
		#region //Actual Tricking
			if railTrickBuffered && railTrickTimer == 0 && !railTrickTres {
				railTrickTimer = railTrickFrames;
				image_index = 0;
				scr_ControllerRumble();
			
				if global.Particles {
					var _particles = ceil(random(2));
				
					scr_RushTrickVFX(3 + _particles);
					scr_RushTrickConfetti(5 + _particles);
				}
			
				if !railTrickUno && !railTrickDos {
					vel += 0.5 * sign(vel);
					railTrickUno = true;
					obj_SFXManager.crowd = true;
					
					if instance_exists(obj_StageTrackerSpeed) {
						scr_EnergyPlayer(5, self);
					} else {
						scr_EnergyPlayer(10, self);
					}
					
					scr_GivePoints(100);
				
					if sonicRush {
						obj_SFXManager.railTrickSonic1 = true;
					} else if blazeRush {
						obj_SFXManager.railTrickBlaze1 = true;
					}
				} else if railTrickUno && !railTrickDos {
					vel += 1 * sign(vel);
					railTrickUno = false;
					railTrickDos = true;
					obj_SFXManager.crowd = true;
				
					if instance_exists(obj_StageTrackerSpeed) {
						scr_EnergyPlayer(10, self);
					} else {
						scr_EnergyPlayer(20, self);
					}
					
					scr_GivePoints(200);
				
					if sonicRush {
						obj_SFXManager.railTrickSonic2 = true;
					} else if blazeRush {
						obj_SFXManager.railTrickBlaze2 = true;
					}
				} else if railTrickDos {
					vel += 2 * sign(vel);
					railTrickDos = false;
					railTrickTres = true;
					obj_SFXManager.crowdComplete = true;
				
					if instance_exists(obj_StageTrackerSpeed) {
						scr_EnergyPlayer(20, self);
					} else {
						scr_EnergyPlayer(30, self);
					}
					
					scr_GivePoints(800);
				
					if sonicRush {
						obj_SFXManager.railTrickSonic3 = true;
					} else if blazeRush {
						obj_SFXManager.railTrickBlaze3 = true;
					}
				}
			}
		#endregion
	} else {
		railTrickUno = false;
		railTrickDos = false;
		railTrickTres = false;
		
		railTrickBuffered = false;
		railTrickBufferTimer = 0;
		
		railTrickTimer = 0;
	}
}


///-----RUSH Mode-----///
function scr_RushMode() {
	#region //Check if you meet the threshold
		if boostEnergy > maxBoostEnergy + 1 && !rushMode {
			rushMode = true;
			scr_SetEnergyPlayer(maxBoostEnergy, self);
			obj_SFXManager.rushModeGain = true;
			scr_ControllerRumble();
		}
	#endregion
	
	#region //Check if in RUSH Mode
		if rushMode {
			boostEnergy = maxBoostEnergy;
		
			if initiateBoost {
				stealBoost = true;
			}
		
			if rushModeTimer > 0 {
				rushModeTimer--;
			} else {
				rushMode = false;
				rushModeLose = true;
				obj_SFXManager.rushModeLose = true;
			}
		} else {
			rushModeTimer = rushModeFrames;
		}
	#endregion
	
	#region //When RUSH Mode ends, if player initiated a Boost while in it, take away half of their TENSION
		if rushModeLose {
			rushModeLose = false;
		
			if stealBoost {
				scr_SetEnergyPlayer(ceil(maxBoostEnergy / 2), self);
				stealBoost = false;
			}
		}
	#endregion
}

function scr_RushModeColorCreate() {
	#region //Actual RUSH Mode Shit
		rushMode = false;
		rushModeTimer = 0;
		rushModeFrames = 360;
		rushModeLose = false;
	
		extraAlpha = 1;
		rushModeColor = false;
		rushModeAlpha = 0;
		
		if !global.MIND {
			rushColor = make_colour_rgb(charR, charG, charB);
		} else {
			rushColor = c_white;
		}
	#endregion
	
	#region //Animation Shit
		anims = 1 / 2;
	
		boostingFrames = 0;
		stompingSprFrames = 0;
	
		speedBreakSprTimer = 0;
		speedBreakSprFrames = 10;
	
		rgAnim = 1 / 3;
		railGrindSprFrames = 0;
	#endregion
	
	#region //After-Image Variables
		pathSize = 101;
	
		for(var i = pathSize - 1; i >= 0; i--) {
			posX[i] = x;
			posY[i] = y;
			toRecordSprite[i] = sprite_index;
			toRecordImage[i] = image_index;
			toRecordXScale[i] = visXScale;
			toRecordYScale[i] = image_yscale;
			toRecordAngle[i] = drawAngle;
		}
	#endregion
	
	#region //After-Images
		with(instance_create_depth(x, y, depth + 1, obj_PlayerAfterImages)) {
			copyPlayer = other.id;
			copyRecord = 1;
			visible = false;
			image_alpha = 1;
			image_blend = other.rushColor;
		}
	
		with(instance_create_depth(x, y, depth + 1, obj_PlayerAfterImages)) {
			copyPlayer = other.id;
			copyRecord = 3;
			visible = true;
			image_alpha = 0.66;
			image_blend = other.rushColor;
		}
	
		with(instance_create_depth(x, y, depth + 1, obj_PlayerAfterImages)) {
			copyPlayer = other.id;
			copyRecord = 5;
			visible = false;
			image_alpha = 0.33;
			image_blend = other.rushColor;
		}
	#endregion
}

function scr_RushModeColorDraw() {
	#region //Actual RUSH Mode Timer
		if rushModeColor {
			if rushModeAlpha < 0.5 {
				rushModeAlpha += 0.01;
			} else {
				rushModeColor = false;
			}
		} else {
			if rushModeAlpha > 0 {
				rushModeAlpha -= 0.01;
			} else {
				rushModeColor = true;
			}
		}
	#endregion
	
	#region //Extra Variables
		var _change = 1;
		var _change2 = 2;
		var _col1 = c_white;
		var _col2 = c_black;
		var _jacobAlpharad = image_alpha * extraAlpha;
	
		if global.MIND {
			_col1 = c_black;
			_col2 = c_white;
		}
	
		extraXscale = lerp(extraXscale, 1, 0.1);
	#endregion
	
	#region //After-Images Pathfinding
		for(var i = pathSize - 1; i > 0; i--) {
			posX[i] = posX[i - 1];
			posY[i] = posY[i - 1];
		
			toRecordSprite[i] = toRecordSprite[i - 1];
			toRecordImage[i] = toRecordImage[i - 1];
			toRecordXScale[i] = toRecordXScale[i - 1];
			toRecordYScale[i] = toRecordYScale[i - 1];
			toRecordAngle[i] = toRecordAngle[i - 1];
		}
	
		posX[0] = x;
		posY[0] = y;
		toRecordSprite[0] = sprite_index;
		toRecordImage[0] = image_index;
		toRecordXScale[0] = visXScale;
		toRecordYScale[0] = image_yscale;
		toRecordAngle[0] = drawAngle;
	#endregion
	
	#region //Attacking Stars
		if attacking {
			if attackStarAngle < 360 {
				attackStarAngle += 1;
			} else {
				attackStarAngle = 0;
			}
			
			if attackStarScaled {
				if attackStarScale > 0 {
					attackStarScale -= 0.01;
				} else {
					attackStarScaled = false;
				}
			} else {
				if attackStarScale < 2 {
					attackStarScale += 0.01;
				} else {
					attackStarScaled = true;
				}
			}
			
			if global.Particles {
				draw_sprite_ext(spr_AttackStar, 0, x - angleSin * 16, floor(y - angleCos * 16), 1 - attackStarScale, 1 - attackStarScale, -attackStarAngle, rushColor, 0.5);
				draw_sprite_ext(spr_AttackStar, 0, x - angleSin * 16, floor(y - angleCos * 16), attackStarScale, attackStarScale, attackStarAngle, rushColor, 0.5);
			}
		} else {
			attackStarScaled = false;
			attackStarScale = 0;
		}
	#endregion
	
	#region //Actually Draw Character
		if global.Outline {
			gpu_set_fog(true, _col2, 0, 1);
				draw_sprite_ext(sprite_index, image_index, round(x) + _change2, round(y), visXScale * extraXscale, image_yscale, drawAngle, image_blend, _jacobAlpharad);
				draw_sprite_ext(sprite_index, image_index, round(x) - _change2, round(y), visXScale * extraXscale, image_yscale, drawAngle, image_blend, _jacobAlpharad);
				draw_sprite_ext(sprite_index, image_index, round(x), round(y) + _change2, visXScale * extraXscale, image_yscale, drawAngle, image_blend, _jacobAlpharad);
				draw_sprite_ext(sprite_index, image_index, round(x), round(y) - _change2, visXScale * extraXscale, image_yscale, drawAngle, image_blend, _jacobAlpharad);
			gpu_set_fog(false, c_black, 0, 1);
	
			gpu_set_fog(true, _col1, 0, 1);
				draw_sprite_ext(sprite_index, image_index, round(x) + _change, round(y), visXScale * extraXscale, image_yscale, drawAngle, image_blend, _jacobAlpharad);
				draw_sprite_ext(sprite_index, image_index, round(x) - _change, round(y), visXScale * extraXscale, image_yscale, drawAngle, image_blend, _jacobAlpharad);
				draw_sprite_ext(sprite_index, image_index, round(x), round(y) + _change, visXScale * extraXscale, image_yscale, drawAngle, image_blend, _jacobAlpharad);
				draw_sprite_ext(sprite_index, image_index, round(x), round(y) - _change, visXScale * extraXscale, image_yscale, drawAngle, image_blend, _jacobAlpharad);
			gpu_set_fog(false, c_black, 0, 1);
		}
	
		#region //Shader Shit
			shader_set(shd_PaletteSwap);
				var _target = shader_get_sampler_index(shd_PaletteSwap, "samp_target");
				var _replace = shader_get_sampler_index(shd_PaletteSwap, "samp_replace");
			
				texture_set_stage(_target, sprite_get_texture(basePal, 0));
				texture_set_stage(_replace, sprite_get_texture(headPal, 0))
			
				draw_sprite_ext(sprite_index, image_index, round(x), round(y), visXScale * extraXscale, image_yscale, drawAngle, image_blend, _jacobAlpharad);
			shader_reset();
		#endregion
	
		if rushMode && !global.SimplifyVFX {
			gpu_set_fog(true, rushColor, 0, 1);
				draw_sprite_ext(sprite_index, image_index, round(x), round(y), visXScale * extraXscale, image_yscale, drawAngle, rushColor, rushModeAlpha * _jacobAlpharad);
			gpu_set_fog(false, c_black, 0, 1);
		}
	#endregion
		
	#region //Boost Sprite
		if boost {
			#region //Boost Sprite
				var _boosting = boostingSprite;
		
				if global.SimplifyVFX {
					_boosting = boostingSpriteSimple;
				}
		
				var _boostingFrames = sprite_get_number(_boosting);
			
				if boostingFrames < _boostingFrames {
					boostingFrames += anims;
				} else {
					boostingFrames = 0;
				}
			#endregion
		
			#region //Boost XScale & Angle
				var _boostXscale = 1;
		
				if vel < 0 {
					_boostXscale = -1;
				}
		
				var _boostAngle = point_direction(0, 0, _boostXscale * vel, _boostXscale * yspd);
		
				if ground {
					if vel == 0 {
						_boostAngle = -90;
					} else {
						_boostAngle = drawAngle;
					}
				} else {
					if vel == 0 && yspd == 0 {
						_boostAngle = -90;
					}
				}
			#endregion
		
			if global.Particles {
				draw_sprite_ext(_boosting, boostingFrames, x - angleSin * 16, floor(y - angleCos * 16), _boostXscale, 1, _boostAngle, c_white, 0.4);
			}
		}
	#endregion
	
	#region //Charging Sprite
		if charging {
			#region //Boost Sprite
				var _boosting = chargingSprite;
		
				if global.SimplifyVFX {
					_boosting = chargingSpriteSimple;
				}
		
				var _boostingFrames = sprite_get_number(_boosting);
			
				if boostingFrames < _boostingFrames {
					boostingFrames += anims;
				} else {
					boostingFrames = 0;
				}
			#endregion
		
			#region //Charge Boost
				var _boostScale = 1;
				
				if boostEnergy >= maxBoostEnergy {
					_boostScale = 1.5;
				}
			#endregion
		
			if global.Particles {
				draw_sprite_ext(_boosting, boostingFrames, x - angleSin * 16, floor(y - angleCos * 16), _boostScale, _boostScale, -90, c_white, 1);
			}
		}
	#endregion
	
	#region //SPEED BREAK Effect
		if speedBreak && !stomping && !boost && abs(vel) >= max_Speed {
			#region //SPEED BREAK Sprite
				var _stompingSprite = stompingSprite;
				var _stompingFrames = sprite_get_number(_stompingSprite);
		
				if stompingSprFrames < _stompingFrames {
					stompingSprFrames += anims;
				} else {
					stompingSprFrames = 0;
				}
			#endregion
		
			#region //SPEED BREAK XScale & Angle
				var _stompingAngle = point_direction(0, 0, vel, yspd);
				var _stompingXscale = 1;
				var _stompingExtraAngle = 0;
		
				if vel < 0 {
					_stompingXscale = -1;
					_stompingExtraAngle = 180;
				}
		
				if ground {
					_stompingAngle = _stompingExtraAngle + drawAngle;
				}
		
				var _extraX = lengthdir_x(40, _stompingAngle);
				var _extraY = lengthdir_y(40, _stompingAngle);
			#endregion
		
			if global.Particles {
				draw_sprite_ext(_stompingSprite, stompingSprFrames, x + _extraX, floor(y - 7 + _extraY), 1, 1, _stompingAngle + 90, c_white, 1);
			}
		}
	#endregion
	
	#region //Slamming Effect
		if stomping or fallVel {
			var _stompingSprite = stompingSprite;
			var _stompingFrames = sprite_get_number(_stompingSprite);
		
			if stompingSprFrames < _stompingFrames {
				stompingSprFrames += anims;
			} else {
				stompingSprFrames = 0;
			}
		
			if global.Particles {
				draw_sprite_ext(_stompingSprite, stompingSprFrames, x, y + 30, 1, 1, 0, c_white, 1);
			}
		}
	#endregion
	
	#region //Debug Bullshit
		if global.DEBUG {
	        //Draw main masks
	        draw_sprite_ext(mask_index, 0, floor(x), floor(y), visXScale, image_yscale, 0, c_white, 0.5);
		
	        //Draw sensor masks
	        draw_sprite_ext(maskBig, 0, floor(x + angleSin * sensorBottomDistance), floor(y + angleCos * sensorBottomDistance), image_xscale, image_yscale, 0, c_white, 0.5);
	        draw_sprite_ext(maskMid, 0, floor(x + sensorSin * 22), floor(y + sensorCos * 22), image_xscale, image_yscale, 0, c_white, 0.8);
	        draw_sprite_ext(maskBig, 0, floor(x - angleSin * sensorTopDistance), floor(y - angleCos * sensorTopDistance), image_xscale, image_yscale, 0, c_white, 0.8);
	        draw_sprite_ext(maskBig, 0, floor(x - angleCos * sensorLeftDistance), floor((y - 2) + angleSin * (sensorLeftDistance)), image_xscale, image_yscale, 0, c_white, 0.8);
	        draw_sprite_ext(maskBig, 0, floor(x + angleCos * sensorRightDistance), floor((y - 2) - angleSin * (sensorRightDistance)), image_xscale, image_yscale, 0, c_white, 0.8);

	        draw_line(floor(x - sensorCos * 8 + sensorSin * 8), floor(y + sensorSin * 8 + sensorCos * 8), floor(x - sensorCos * 8 + sensorSin * 36), floor(y + sensorSin * 8 + sensorCos * 36))
	        draw_line(floor(x + sensorCos * 8 + sensorSin * 8), floor(y - sensorSin * 8 + sensorCos * 8), floor(x + sensorCos * 8 + sensorSin * 36), floor(y - sensorSin * 8 + sensorCos * 36))
		
			draw_sprite_ext(maskMain, 0, floor(x), floor(y) + sensorMainYDist, image_xscale, image_yscale, 0, c_white, 0.5);
	    }
	#endregion
}
