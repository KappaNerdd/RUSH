function scr_RingsPlayer(_amount = 1, _enemComb = true) {
	global.Rings += _amount;
	obj_SFXManager.funkinFav = true;
	
	if instance_exists(obj_Timer) {
		obj_Timer.trinket = true;
		obj_Timer.trinketFrames = 0;
		obj_Timer.trinketScale = 1.5;
	}
	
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