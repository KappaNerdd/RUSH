active = false;
scr_ULTRAPARRY(180);		
scr_ControllerRumble();
						
//Powers
if powerUp == 0 or powerUp == 1 or powerUp == 2 {
	scr_EnergyPlayer(powers[powerUp][0], giveCharPower);
} else if powerUp == 3 or powerUp == 4 or powerUp == 5 or powerUp == 6 {
	scr_RingsPlayer(powers[powerUp][0]);
	scr_EnemyCombo(0, 300, 1);
}
	
if global.Particles {
	repeat(8) {
		instance_create_depth(x, y, depth, obj_PowerOrbPart);
	}
}

if instance_exists(obj_PowerUpHUD) {
	with(obj_PowerUpHUD) {
		hudTimer = 180;
		sprite_index = other.powers[other.powerUp][global.MIND + 1];
		powerText = other.powers[other.powerUp][3];
	}
} else {
	with(instance_create_depth(-1000000, 0, 0, obj_PowerUpHUD)) {
		sprite_index = other.powers[other.powerUp][global.MIND + 1];
		powerText = other.powers[other.powerUp][3];
	}
}
		
obj_SFXManager.itemBreak = true;
