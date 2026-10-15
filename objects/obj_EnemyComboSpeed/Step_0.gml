//Visibility
if global.DisableHUD {
	visible = false;
} else {
	if enemyCombo > 0 {
		createBonus = false;
		
		if !global.SimplifyVFX {
			if enemyComboTimer < 100 {
				if visibleTimer > 0 {
					visibleTimer--;
				} else {
					visibleTimer = 2;
					visible = !visible;
				}
			} else {
				visibleTimer = 2;
				visible = true;
			}
		} else {
			visible = true;
		}
	}
}

//Combo Check
if enemyCombo <= 0 && enemyCombo < 5 {
	enemyIndex = 0;
	mult = 1;
} else if enemyCombo >= 5 && enemyCombo < 10 {
	enemyIndex = 1;
	mult = 1.25;
} else if enemyCombo >= 10 && enemyCombo < 15 {
	enemyIndex = 2;
	mult = 1.5;
} else if enemyCombo >= 15 && enemyCombo < 20 {
	enemyIndex = 3;
	mult = 1.75;
} else if enemyCombo >= 20 && enemyCombo < 30 {
	enemyIndex = 4;
	mult = 2;
} else if enemyCombo >= 30 && enemyCombo < 40 {
	enemyIndex = 5;
	mult = 2.25;
} else if enemyCombo >= 40 {	
	enemyIndex = 6;
	mult = 2.5;
}

if !global.MIND {
	image_index = enemyIndex;
} else {
	sprite_index = comboNames[enemyIndex];
}

//Enemy Combo Timer
if enemyComboTimer > 0 {
	enemyComboTimer--;
} else {
	if !createBonus {
		createBonus = true;
		scr_BonusPoints((500 * enemyCombo) * mult);
		enemyCombo = 0;
	}
}
