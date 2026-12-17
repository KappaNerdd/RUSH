window_set_cursor(cr_none);

checkInst = noone;

mouseControl = false;

mouseXPrev = mouse_x;
mouseYPrev = mouse_y;

scrollMult = 1;

xspd = 0;
yspd = 0;

moveTimer = 0;
moveFrames = 10;

runSpd = 2;

objName = "";

image_xscale = 2;
image_yscale = 2;

depth = -1000;

camTimer = 0;
camFrames = 10;

camXSpd = 0;
camYSpd = 0;

camOffX = 0;
camOffY = 0;

newCamX = 0;
newCamY = 0;

camX = scr_GetCamPosX();
camY = scr_GetCamPosY();
camWidth = camera_get_view_width(view_camera[0]);
camHeight = camera_get_view_height(view_camera[0]);