if instance_exists(copyPlayer) {
	if copyPlayer != noone {
		if copyPlayer.canAfterImage {
			if !global.SimplifyVFX {
				visible = !visible;
			} else {
				visible = true;
			}
			
			altAlpha = 1;
			
			x = copyPlayer.posX[copyRecord];
			y = copyPlayer.posY[copyRecord];
		
			sprite_index = copyPlayer.toRecordSprite[copyRecord];
			image_index = copyPlayer.toRecordImage[copyRecord];
			image_xscale = copyPlayer.toRecordXScale[copyRecord];
			image_yscale = copyPlayer.toRecordYScale[copyRecord];
			image_angle = copyPlayer.toRecordAngle[copyRecord];
		} else {
			altAlpha = 0;
		}
	}
} else {
	instance_destroy();
}
