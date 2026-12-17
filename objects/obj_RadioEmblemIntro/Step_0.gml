var _camX = scr_GetCamPosX();
var _camY = scr_GetCamPosY();

if waitTimer > 0 {
	waitTimer--;
} else {
	sprX = ease(sprX, 640, 0.01, Easings.ELASTIC_O);
	angle = ease(angle, 0, 0.01, Easings.ELASTIC_O);
	
	if sprX >= 639.5 {
		if !trans {
			scale /= 2;
			trans = true;
		} else {
			scale += 0.5;
			
			if scale >= 12 {
				instance_create_depth(-10000, -100, -10, obj_RadioIntro);
				instance_create_depth(-10000, -100, -10, obj_RadioManager);
				instance_create_depth(-10000, -100, -15, obj_RadioChar);
				instance_create_depth(-10000, -100, -50, obj_RadioIcon);
				instance_create_depth(-10000, -100, -110, obj_RadioName);
				instance_create_depth(-10000, -100, -110, obj_RadioBPM);
				
				set_song_ingame(scr_FindRadioMusLoop(scr_RadioVariable()));
				scr_BPMCreate(scr_FindRadioMusBPM(scr_RadioVariable()));
				
				instance_destroy();
			}
		}
	}
}