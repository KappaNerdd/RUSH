if !transComplete {
	if colorRed < 255 {
	    colorRed += 20 / division;
	}

	if colorGreen < 255 && colorRed > 255 / 2.5 {
	    colorGreen += 20 / division;
	}

	if colorBlue < 255 && colorGreen > 255 / 2.5 {
		colorBlue += 20 / division;
	}

	//End the transition:
	if colorBlue == 255 {
	    if image_alpha < 1 {
	       image_alpha += 0.20 / division;
	    } else {
			if !transComplete {
				transComplete = true;
				room_goto(target_rm);
			}
		}
	}
} else {
	if image_alpha >= 0.99 {
		if !spawnPlayer {
			if global.PlayerID != noone && instance_exists(global.PlayerID) {
				global.PlayerID.x = global.statData.saveX;
				global.PlayerID.y = global.statData.saveY;
			}
			
			if global.PartnerID != noone && instance_exists(global.PartnerID) {
				global.PartnerID.x = global.statData.saveX;
				global.PartnerID.y = global.statData.saveY;
			}
			
			spawnPlayer = true;
		}
	}
	
	if colorRed > 0 && colorGreen <= 0 {
	    colorRed -= 20 / division;
	}

	if colorGreen > 0 && colorBlue <= 0 {
	    colorGreen -= 20 / division;
	}

	if colorBlue > 0 {
		colorBlue -= 20 / division;
	}
	
	if colorRed == 0 {
		if image_alpha > 0 {
			image_alpha -= 0.20 / division;
		}
	}
	
	if image_alpha <= 0 {
		instance_destroy();
	}
}