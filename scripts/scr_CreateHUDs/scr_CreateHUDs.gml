function scr_HUDBase(_hp = true, _tp = true, _track = global.PlayerID) {
	if _hp {
		if !instance_exists(obj_NewHealthHUD) {
			instance_create_depth(-10000, 0, -5, obj_NewHealthHUD);
		}
	}
	
	if _tp {
		if !instance_exists(obj_NewTENSIONHUD) {
			with(instance_create_depth(-10000, 0, -5, obj_NewTENSIONHUD)) {
				trackChar = _track;
			}
		}
	}
}

function scr_HUDTime(_reset = true, _count = false, _track = obj_StageTrackerSpeed) {
	if !instance_exists(obj_HUDNewTimer) {
		with(instance_create_depth(-10000, 0, -5, obj_HUDNewTimer)) {
			if _reset {
				global.GameTime = 0;
			}
			
			global.countUp = _count;
			tracker = _track;
		}
	}
}

function scr_HUDScore(_reset = true, _track = obj_StageTrackerSpeed) {
	if !instance_exists(obj_HUDNewPoints) {
		with(instance_create_depth(-10000, 0, -5, obj_HUDNewPoints)) {
			if _reset {
				global.GameScore = 0;
			}
			
			tracker = _track;
		}
	}
}

function scr_HUDRings(_reset = true, _track = obj_StageTrackerSpeed) {
	if !instance_exists(obj_HUDNewTrinkets) {
		with(instance_create_depth(-10000, 0, -5, obj_HUDNewTrinkets)) {
			if _reset {
				global.Rings = 0;
			}
			
			tracker = _track;
		}
	}
}

function scr_HUDEggman(_reset = true, _track = obj_StageTrackerSpeed) {
	if !instance_exists(obj_HUDNewEnemies) {
		with(instance_create_depth(-10000, 0, -5, obj_HUDNewEnemies)) {
			if _reset {
				global.EnemyCount = 0;
			}
			
			tracker = _track;
		}
	}
}

function scr_HUDEnemyCombo() {
	if !instance_exists(obj_EnemyComboSpeed) {
		instance_create_depth(-10000, 0, -5, obj_EnemyComboSpeed);
	}
}
	
function scr_CreateEnemyCounter(_enemies = 1) {
	with(instance_create_depth(-100, 0, -10, obj_EnemyCounter)) {
		enemyCount = _enemies;
		baseCount = _enemies;
	}
}