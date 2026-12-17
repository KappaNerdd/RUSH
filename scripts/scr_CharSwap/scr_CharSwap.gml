function scr_CreateSwap() {
	canSwap = false;
	swapTimer = 0;
	swapFrames = 90;
}

function scr_SwapChars() {
	var _control = action3_Key;
	
	if swapTimer > 0 {
		swapTimer--;
	}
	
	if global.Player2Con == 13 && global.PartnerID != noone
	&& ((localPlayerID == 0 && !global.PartnerDead)
	or (localPlayerID == 1 && !global.PlayerDead)) {
		if _control {
			if canSwap && swapTimer <= 0 && !instance_exists(obj_RoomTransParent) {
				scr_SwapSpeed();
			} else {
				obj_SFXManager.menuCancel = true;
				obj_SFXManager.funkinLocked = true;
			}
		}
	}
}

function scr_SwapSpeed() {
	with(instance_create_depth(x, y, depth - 300, obj_CharSwapVFX)) {
		trackChar = global.PartnerID;
		image_blend = scr_AltRGB("p2", "alt");
	}
	
	if !instance_exists(obj_StageTrackerAction) {
		with(instance_create_depth(x, y, depth, global.PartnerID)) {
			#region //Other Checks
				image_index = other.image_index;
				mask_index = other.mask_index;
				x = other.x;
				y = other.y;
				scr_SetTrickChar(id);
							
				if other.localPlayerID == 0 {
					localPlayerID = 1;
								
					if scr_GetOtherChar("p2")[global.PartnerChar].check.leftFace {
						if other.leftFacer {
							face_Left = other.face_Left;
						} else {
							if other.visXScale == 1 {
								face_Left = false;
							} else {
								face_Left = true;
							}
						}
					} else {
						if other.leftFacer {
							if other.face_Left {
								visXScale = -1;
							} else {
								visXScale = 1;
							}
						} else {
							visXScale = other.visXScale;
						}
					}
				} else {
					localPlayerID = 0;
								
					if scr_GetOtherChar()[global.SelectedPlayer].check.leftFace {
						if other.leftFacer {
							face_Left = other.face_Left;
						} else {
							if other.visXScale == 1 {
								face_Left = false;
							} else {
								face_Left = true;
							}
						}
					} else {
						if other.leftFacer {
							if other.face_Left {
								visXScale = -1;
							} else {
								visXScale = 1;
							}
						} else {
							visXScale = other.visXScale;
						}
					}
				}
			#endregion
					
			#region //State Checks
				ground = other.ground;
				jumping = other.jumping;
				realJumping = other.realJumping;
				dJumping = other.dJumping;
				ducking = other.ducking;
				look_up = other.look_up;
				sliding = other.sliding;
				speedBreak = other.speedBreak;
				boost = other.boost;
				airBoost = other.airBoost;
				stealBoost = other.stealBoost;
				rushMode = other.rushMode;
				can_Move = other.can_Move;
				can_MoveFULL = other.can_MoveFULL;
				specialIdle = other.specialIdle;
				slowSkid = other.slowSkid;
				slow_Down = other.slow_Down;
				falling = other.falling;
				skid = other.skid;
			#endregion
					
			#region //Number Checks
				vel = other.vel;
				yspd = other.yspd;
				extraXscale = other.extraXscale;
				drawAngle = other.drawAngle;
				angle = other.angle;
				boostEnergy = other.boostEnergy;
				rushTrickCombo = other.rushTrickCombo;
				terrainLayer = other.terrainLayer;
			#endregion
					
			#region //Timer Checks
				speedBreakTimer = other.speedBreakTimer;
				rushModeTimer = other.rushModeTimer;
				noMoveTimer = other.noMoveTimer;
				specialIdleTimer = other.specialIdleTimer;
				dustCreateTimer = other.dustCreateTimer;
				whoopsTimer = other.whoopsTimer;
				boostBarTimer = other.boostBarTimer;
				swapTimer = swapFrames;
			#endregion
					
			#region //Air-Trick Check
				upLaunch = other.upLaunch;
				sideLaunch = other.sideLaunch;
				rainbowLaunch = other.rainbowLaunch;
	
				rampRing = other.rampRing;

				beforeTrick = other.rampRing;
	
				preTrickTimer = other.preTrickTimer;
	
				didTrick = other.didTrick;
				trick = other.trick;
				altTrick = other.altTrick;
				altTrickTimer = other.altTrickTimer;
	
				trickWait = other.trickWait;
				trickTimer = other.trickTimer;

				rightTrick = other.rightTrick;
				leftTrick = other.leftTrick;
				sideTrickTimer = other.sideTrickTimer;

				upTrick = other.upTrick;
				upTrickTimer = other.upTrick;
	
				backTrick = other.backTrick;
				backTrickTimer = other.backTrickTimer;
	
				rushTrick = other.rushTrick;
				randomTrick = other.randomTrick;
	
				rushTrickTimer = other.rushTrickTimer;
	
				rushTrickFinish = other.rushTrickFinish;
				rushTrickFinishTimer = other.rushTrickFinishTimer;
	
				getScore = other.getScore;
	
				altFinish = other.altFinish;
			#endregion
					
			#region //Rail-Trick Check
				railTrickUno = other.railTrickUno;
				railTrickDos = other.railTrickDos;
				railTrickTres = other.railTrickTres;
		
				railTrickBuffered = other.railTrickBuffered;
				railTrickBufferTimer = other.railTrickBufferTimer;
		
				railTrickTimer = other.railTrickTimer;
			#endregion
					
			#region //Charge Check
				preCharge = other.preCharge;
				preChargeTimer = other.preChargeTimer;
				charging = other.charging;
				chargeTimer = other.chargeTimer;
				altChargeTimer = other.altChargeTimer;
				rushChargeTimer = other.rushChargeTimer;
				boostChargeTimer = other.boostChargeTimer;
			#endregion
					
			#region //Invincible Check
				invincible = other.invincible;
				invincibleTimer = other.invincibleTimer;
				invincibleFrames = other.invincibleFrames;
				invincibleVisibleTimer = other.invincibleVisibleTimer;
			#endregion
		}
					
		scr_TrackPlayerEN(global.PartnerID);
		scr_SetCamFollow(global.PartnerID);
	}
	
	with(obj_NewTENSIONHUD) {
		meterAngle = 360;
	}
	
	with(obj_NewHealthHUD) {
		if !iconSwap {
			with(obj_EnemyParent) {
				if launched {
					charKiller = global.SetPartnerID;
				}
			}
						
			global.Girly = scr_GetOtherChar("p2")[global.SelectedPartner].check.girly;
			global.PlayerChar = global.SelectedPartner;
			global.PartnerChar = global.SelectedPlayer;
			global.PlayerID = global.SetPartnerID;
			global.PartnerID = global.SetPlayerID;
			global.ExtraChar = global.SetExtraPart;
			global.ExtraPart = global.SetExtraChar;
				
			iconBallAngle = 720;
			fullHealth[0] = global.PHealth;
			fullHealth[1] = global.Health;
		} else {
			with(obj_EnemyParent) {
				if launched {
					charKiller = global.SetPlayerID;
				}
			}
						
			global.Girly = scr_GetOtherChar()[global.SelectedPlayer].check.girly;
			global.PlayerChar = global.SelectedPlayer;
			global.PartnerChar = global.SelectedPartner;
			global.PlayerID = global.SetPlayerID;
			global.PartnerID = global.SetPartnerID;
			global.ExtraChar = global.SetExtraChar;
			global.ExtraPart = global.SetExtraPart;
						
			fullHealth[0] = global.Health;
			fullHealth[1] = global.PHealth;
		}
		
		iconSwap = !iconSwap;
		iconAngle = 360;
		iconSwapped = true;
		scr_PlaySound(snd_RadioUnClick);
					
		if instance_exists(obj_StageTrackerSpeed) && global.Jukebox == 0 {
			if global.Girly {
				set_song_ingame(scr_SLevelCheck().musicTrackGirly, 0, 0, 1, scr_GetMusPos());
			} else {
				set_song_ingame(scr_SLevelCheck().musicTrack, 0, 0, 1, scr_GetMusPos());
			}
		}
		
		if instance_exists(obj_StageTrackerSpeed) {
			if instance_exists(obj_Trinket) {
				with(obj_Trinket) {
					sprite_index = scr_GetCharTrinket();
				}
			}
			
			if instance_exists(obj_LostTrinkets) {
				with(obj_LostTrinkets) {
					sprite_index = scr_GetCharTrinket();
				}
			}
		}
	}
				
	instance_destroy();
}