global.font_main = font_add_sprite_ext(spr_ARFont, " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~ÑñÁáÉéÍíÓóÚúÜü¡¿ºª", true, 1);
global.TrickFont = font_add_sprite_ext(spr_TrickComboNumbers, "0123456789", true, 1);
global.TimerFont = font_add_sprite_ext(spr_FontTimer, "0123456789.:", true, 0);
global.CheckpointTimerFont = font_add_sprite_ext(spr_CheckpointTimer, "0123456789.:", true, 0);
global.CheckpointTimerFontHead = font_add_sprite_ext(spr_CheckpointTimerHead, "0123456789:.", true, 0);
global.LifeFont = font_add_sprite_ext(spr_LifeFont, "/x-+0123456789", true, 0);
global.EnemyComboFont = font_add_sprite_ext(spr_FontEnemyCombo, "0123456789.:,", true, -3);
global.EnemyComboFontHead = font_add_sprite_ext(spr_FontEnemyComboHead1, "0123456789+-x/%:.,", true, 0);
global.EnemyComboFontHead2 = font_add_sprite_ext(spr_FontEnemyComboHead2, "0123456789+-x/%:.,", true, 0);
global.EnemyComboFontHead3 = font_add_sprite_ext(spr_FontEnemyComboHead3, "0123456789+-x/%:.,", true, 0);
global.BoomboxFont = font_add_sprite_ext(spr_BoomboxNum, "0123456789CU", true, -2);
global.DRDamageFont = font_add_sprite_ext(spr_DRDamageFont, "0123456789+-MAX", true, 0);
global.CounterFont = font_add_sprite_ext(spr_FontCounter, "0123456789+-x/%:.,", true, 0);
global.CounterWhiteFont = font_add_sprite_ext(spr_FontCounterWhite, "0123456789+-x/%:.,", true, 0);
global.FreeplayFont = font_add_sprite_ext(spr_FontFreeplay, "0123456789:.,", true, 0);
global.FreeplayDimFont = font_add_sprite_ext(spr_FontFreeplayDim, "0123456789:.,", true, 0);
global.RadioFont = font_add_sprite_ext(spr_RadioFont, "0123456789BPM", true, 6);

global.ColTime = 0;

recordGIF = false;
gifID = noone;