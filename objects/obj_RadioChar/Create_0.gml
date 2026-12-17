startX = 0;
startY = 0;

offX = 0;
offY = 0;

startXScale = image_xscale;
startYScale = image_yscale;
extraScale = 0;
scrollSpd = 0.05;
bop = true;
antiA = false;

chosenAlpha = 0;
chosenObj = false;

selected = false;
hovered = false;

oName = "char.png";

sprite_index = scr_FindRadioChar(scr_RadioVariable());

alarm_set(0, 1);