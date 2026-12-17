#region //Depth, Alpha, Scale & BPM
	depth = -10;
	image_alpha = 0.35;
	image_xscale = 12;
	image_yscale = 12;
	mainMenuAlpha = 0;
	
	bgCol1 = scr_GetOtherChar()[global.PlayerChar].col.main[0];
	bgCol2 = scr_GetOtherChar()[global.PlayerChar].col.main[1];
	bgCol3 = scr_GetOtherChar()[global.PlayerChar].col.main[2];
	
	setBGCol1 = scr_GetOtherChar()[global.PlayerChar].col.main[0];
	setBGCol2 = scr_GetOtherChar()[global.PlayerChar].col.main[1];
	setBGCol3 = scr_GetOtherChar()[global.PlayerChar].col.main[2];
	
	bgColDone = false;
	bgColTimer = 300;
	bgColFrames = 300;
	
	scr_BPMCreate(140);
	set_song_ingame(mus_FunknRushNew);
#endregion

#region //Menu Navigation
	for(var i = 0; i < 2; i++) {
		moveTimer[i] = 1;
		moveFrames[i] = 16;
		rightArrow[i] = false;
		leftArrow[i] = false;
		switchCost[i] = false;
		cancel[i] = false;
		cancelTimer[i] = 0;
		cancelFrames[i] = 45;
	}
#endregion

#region //Positions & Animations
	extraScale = 0;
	
	srSpikesX = -150;
	srSpikesFrames = 0;
	
	charNameY = 216;
	
	for(var i = 0; i < 2; i++) {
		if i == 0 {
			prevPosX[i] = -500;
			charPosX[i] = -500;
			confirmX[i] = -1000;
		} else {
			prevPosX[i] = 500;
			charPosX[i] = 500;
			confirmX[i] = 1000;
		}
		
		charPosY[i] = 432 + 100;
		prevChar[i] = 0;
		prevCol[i] = c_white;
		
		iconAngle[i] = 720;
		iconScale[i] = 0;
		iconType[i] = "normal";
		iconFrames[i] = 0;
		
		ballAngle[i] = 0;
		ballScale[i] = 0;
		menuAngle[i] = 720;
		
		lockAnim[i] = false;
		lockFrames[i] = 0;
		
		boxFrames[i] = 0;
		boxAnim[i] = 1 / 6;
	}
#endregion

#region //Confirm Character
	playerDone = false;
	partnerDone = false;
	playerCon = 0;

	confirmed = false;
	confirmedTimer = 60;
	confirmedOpacity = 0;
	bothChars = false;
	bothCharTimer = 150;
	confirmedChars = false;
	confirmedBack = 0;

	cancelled = false;
	cancelledTimer = 30;
	
	global.SelectedPlayer = global.PlayerChar;
	global.SelectedCostume = global.PlayerCostume;
	
	global.SelectedPartner = global.PartnerChar;
	global.SelectedPartCost = global.PartnerCostume;
	
	setPlayer = global.PlayerChar;
	setPartner = global.PartnerChar;
	
	setPlayCost = global.PlayerCostume;
	setPartCost = global.PartnerCostume;
	
	setExtraChar = global.ExtraChar;
	setExtraPart = global.ExtraPart;
	
	setGirly = global.Girly;
#endregion