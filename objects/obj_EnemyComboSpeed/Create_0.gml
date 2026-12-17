depth = -5;

comboX = 10;
comboY = 330;

for(var i = 0; i < 3; i++) {
	newX[i] = 0;
	newY[i] = 0;
}

visibleTimer = 2;
createBonus = true;

enemyCombo = 0;
enemyComboTimer = 0;
enemyComboFrames = 300;

enemyIndex = 0;
sizeChange = 1;
mult = 1;
sprAngle = 0;
angleCheck = 0;

var _ranUltra = irandom_range(1, 10);

if _ranUltra == 1 {
	comboNames = [
		[spr_StyleRankF, spr_StyleRankFHead, "styleUltra_F"],
		[spr_StyleRankD, spr_StyleRankDHead, "styleUltra_D"],
		[spr_StyleRankC, spr_StyleRankCHead, "styleUltra_C"],
		[spr_StyleRankB, spr_StyleRankBHead, "styleUltra_B"],
		[spr_StyleRankA, spr_StyleRankAHead, "styleUltra_A"],
		[spr_StyleRankS, spr_StyleRankSHead, "styleUltra_S"],
		[spr_StyleRankU, spr_StyleRankUHead, "styleUltra_P"],
	]
} else {
	comboNames = [
		[spr_StyleRankF, spr_StyleRankFHead, "style_F"],
		[spr_StyleRankD, spr_StyleRankDHead, "style_D"],
		[spr_StyleRankC, spr_StyleRankCHead, "style_C"],
		[spr_StyleRankB, spr_StyleRankBHead, "style_B"],
		[spr_StyleRankA, spr_StyleRankAHead, "style_A"],
		[spr_StyleRankS, spr_StyleRankSHead, "style_S"],
		[spr_StyleRankP, spr_StyleRankPHead, "style_P"],
	]
}

if global.MIND {
	hitSpr = spr_StyleHITSHead;
} else {
	hitSpr = spr_StyleHITS;
}

scr_FontCreate();