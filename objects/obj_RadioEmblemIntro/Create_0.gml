window_set_size(1280 * global.optionsData[3].windowSize, 960 * global.optionsData[3].windowSize);
scr_FindRadios();
scr_FindCustomRadios();

sprite_index = scr_FindRadioEmblem(scr_RadioVariable());

sprX = -60;
sprY = 480;

waitTimer = scr_FindRadioMusWait(scr_RadioVariable()) * 60;
scale = 0.5;
angle = 720;

depth = -10000;

trans = false;

scr_PlaySound(scr_FindRadioMusIntro(scr_RadioVariable()));