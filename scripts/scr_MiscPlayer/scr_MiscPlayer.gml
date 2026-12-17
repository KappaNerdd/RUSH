function scr_RingsPlayer(_amount = 1, _enemComb = true) {
	global.Rings += _amount;
	obj_SFXManager.funkinFav = true;
	
	if _enemComb {
		scr_EnemyCombo(0, 15, 1);
	}			
}
	
function scr_TrickCombo(_check = "") {
	if instance_exists(obj_TrickCombo) {
		with(obj_TrickCombo) {
			if trickChar == other.id {
				if !completed && !died {
					extraTextY += 5;
				}
		
				if !completed {
					switch(_check) {
						case "complete":
							charTrick++;
							completed = true;
							scr_PlaySound(snd_StarComboTrick);
						break;
				
						case "die":
							died = true;
						break;
					}
				}
			}
		}
	}
}
	
function scr_BoostShake() {
	if instance_exists(obj_NewTENSIONHUD) {
		with(obj_NewTENSIONHUD) {
			if trackChar == other.object_index {
				boostShake = true;
				boostShakeTimer = boostShakeFrames;
			}
		}
	}
}
	
function scr_TrackPlayerEN(_dawg = global.PlayerID) {
	with(obj_NewTENSIONHUD) {
		trackChar = _dawg;
	}
}

function scr_SetTrickChar(_blud) {
	if instance_exists(obj_TrickCombo) {
		with(obj_TrickCombo) {
			trickChar = _blud;
		}
	}
}