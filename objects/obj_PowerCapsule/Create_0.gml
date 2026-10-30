powers = [
	[100, spr_PowerTEN100, spr_PowerTEN100Head, "hud_Ten100"], //Boost Power 1
	[200, spr_PowerTEN200, spr_PowerTEN200Head, "hud_Ten200"], //Boost Power 2
	[300, spr_PowerTENMax, spr_PowerTENMaxHead, "hud_TenMax"], //Boost Power 3
	[5, spr_PowerTRINKET5, spr_PowerTRINKET5Head, "hud_Trink5"], //5 Rings
	[10, spr_PowerTRINKET10, spr_PowerTRINKET10Head, "hud_Trink10"], //10 Rings
	[20, spr_PowerTRINKET20, spr_PowerTRINKET20Head, "hud_Trink20"], //20 Rings
	[50, spr_PowerTRINKET50, spr_PowerTRINKET50Head, "hud_Trink50"], //50 Rings
	[5, 10, 20, 50] //Random Rings
]

powerY = y;
powerAngle = random_range(-360, 360);
powerSpeed = random_range(-5, 5);

randomPower = false;
randomTimer = 0;
randomFrames = 5;

giveCharPower = noone;

active = true;
powerUp = 0;
homingAttackable = true;

powerFrames = 0;

if global.MIND {
	powerAnim = 1 / 12;
} else {
	powerAnim = 1 / 8;
}