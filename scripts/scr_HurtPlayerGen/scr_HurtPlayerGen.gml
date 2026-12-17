function scr_HurtPlayer(_damage, _knockback, _imageXscale, _yKnockback, _ringsFly = true, _hitStop = 10, _ignore = false) {
	if !invincible {
		var _ringMult = 1;
		var _player = "player";
		
		if localPlayerID == 1 {
			_player = "p2";
		}
		
		if instance_exists(obj_StageTrackerSpeed) {
			if global.Rings >= 50 && !_ignore {
				_ringMult = 2;
			}
		}
		
		if instance_exists(obj_NewHealthHUD) {
			if global.Player2Con == 13 {
				obj_NewHealthHUD.hurt[0] = true;
				obj_NewHealthHUD.hurtHealthTimer[0] = obj_NewHealthHUD.hurtHealthFrames[0];
				obj_NewHealthHUD.hurtHealthCheck[0] = true;
			} else {
				obj_NewHealthHUD.hurt[localPlayerID] = true;
				obj_NewHealthHUD.hurtHealthTimer[localPlayerID] = obj_NewHealthHUD.hurtHealthFrames[localPlayerID];
				obj_NewHealthHUD.hurtHealthCheck[localPlayerID] = true;
			}
		}
		
		scr_DamageHealth(_damage / _ringMult, _player);
		scr_StopCharShit();
		scr_ScreenShake();
		scr_ControllerRumble();
		scr_BoostShake();
		
		if _ringsFly {
			scr_LoseTrinkets();
		}
		
		scr_StopCharControls();
		scr_BonusPoints(-10000 * (_damage / 100000));
	
		var _basedX = _imageXscale;
		
		if abs(vel) < max_Speed {
			if leftFacer {
				if !face_Left {
					vel = -_knockback;
				} else {
					vel = _knockback;
				}
			} else {
				vel = -_knockback * visXScale;
			}
		} else {
			if !leftFacer {
				visXScale = -sign(vel);
			} else {
				if vel > 0 {
					face_Left = true;
				} else {
					face_Left = false;
				}
			}
		}
		
		ground = false;
		jumping = true;
		yspd = _yKnockback;
		speedBreak = false;
		playerHurt = true;
		invincible = true;
		slowSkid = false;
		angle = 0;
		scr_HitStop(true, 10);
		
		event_user(0);
		event_user(3);
		
		scr_LowerEnemyCombo();
		
		if rushTrickCombo > 0 {
			obj_SFXManager.crowdAww = true;
			event_user(1);
			rushTrickCombo = 0;
		}
		
		scr_EnergyPlayer(-50, self);
		
		obj_SFXManager.playerHurt = true;
		obj_SFXManager.lightHit = true;
	}
}

function scr_DamageHealth(_damage = 100000, _player = "player") {
	if _player == "p2" or _player == "partner" {
		if global.PHealth > _damage {
			global.PHealth -= _damage;
		} else {
			global.PHealth = 0;
		}
	} else {
		if global.Health > _damage {
			global.Health -= _damage;
		} else {
			global.Health = 0;
		}
	}
}

function scr_LoseTrinkets(_loseRings = 50) {
	if instance_exists(obj_StageTrackerSpeed) {
		//Lose Trinkets
		var _rings = 0;
		var _ringStartAngle = 101.25;
		var _ringAngle = _ringStartAngle;
		var _ringFlip = false;
		var _ringSpeed = 5;
		var _ringCheck = _loseRings;
	
		if global.Rings < _loseRings {
			_ringCheck = global.Rings;
		}
  
		//Perform loop while the ring counter is less than number of lost rings
		while _rings < _ringCheck {
		    //Create the ring
			var _ringID = instance_create_depth(global.PlayerID.x, global.PlayerID.y - 26, global.PlayerID.depth - 1, obj_LostTrinkets);
		
		    _ringID.ringXSpeed = cos(_ringAngle) * _ringSpeed;
		    _ringID.ringYSpeed = -sin(_ringAngle) * _ringSpeed;
			_ringID.terrainLayer = terrainLayer;
     
		    //Every ring created will be moving at the same angle as the other in the current pair, but flipped the other side of the circle
		    if _ringFlip {
		        _ringID.ringXSpeed = _ringID.ringXSpeed * -1;
		        _ringAngle += 22.5;
		    }
    
		    //Toggle flip
		    _ringFlip = !_ringFlip;
    
		    //Increment counter
		    _rings += 1;
    
		    //If we are halfway, start second "circle" of rings with lower speed
		    if _rings == _ringCheck / 2 {
		        _ringSpeed = 3;
		        _ringAngle = _ringStartAngle;
		    }
		}
		
		if global.Rings > 0 {
			scr_PlaySound(snd_TrinkLose);
		}
		
		if global.Rings > _ringCheck {
			global.Rings -= _ringCheck;
		} else {
			global.Rings -= global.Rings;
		}
	}
}

function scr_HitStop(_stop = true, _stopTimer = 5) {
	if !_stop {
		hitStopped = false;
		hitStopTimer = 0;
		can_MoveFULL = true;
	} else {
		hitStopped = true;
		hitStopTimer = _stopTimer;
		can_MoveFULL = false;
	}
}
	