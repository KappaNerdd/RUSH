depth = 0;

comboX = 10;
comboY = 260;

newX = 0;
newY = 0;

newX2 = 0;
newY2 = 0;

newX3 = 0;
newY3 = 0;

visibleTimer = 2;
createBonus = true;

enemyCombo = 0;
enemyComboTimer = 0;
enemyComboFrames = 300;

enemyIndex = 0;
sizeChange = 1;
mult = 1;

if !global.MIND {
	image_speed = 0;
} else {
	image_speed = 1;
}
	
image_index = 0;

comboNames = [
	spr_EnemyComboOkHead,
	spr_EnemyComboAightHead,
	spr_EnemyComboNiceHead,
	spr_EnemyComboGoodHead,
	spr_EnemyComboSickHead,
	spr_EnemyComboDamnHead,
	spr_EnemyComboFuckHead,
	spr_EnemyCombo69Head,
]

instance_create_depth(x, y, depth, obj_NewHealthHUD);

with(instance_create_depth(-10000, 0, 0, obj_NewTENSIONHUD)) {
	trackChar = global.PlayerID;
}

scr_FontCreate();