function scr_CharDataKappa() {
	///-----RGB Colors-----///
	if !global.MIND && global.PlayerChar != 0 {
		charR = 010; 
		charG = 036; 
		charB = 203;
	} else {
		charR = 255;
		charG = 255;
		charB = 255;
	}
	
	///-----Number Variables-----///
	
	//Angle
	drawAngle = 0;

	//Speed
	acc = 0.09;
	normalAcc = 0.09;
	
	dcc = 0.18;
	fric = 0.09;
	vel = 0;
	max_Speed = 11;
	full_Speed = 16;
	boost_Speed = 18;

	//Jump Speed & Gravity
	grav = 0.25;
	yspd = 0;
	
	jspd = 7.1;
	normalJspd = 7.1;
	railJspd = -14.2;
	
	termVel = 30;
	normalTermVel = 30;
	
	backTrickBoost = 9;
	backTrickUpBoost = -5.5;
	sideTrickBoost = 14;
	fullTrickBoost = 17;
	upTrickBoost = -11;
	
	//360 movement
	acos = 1;
	asin = 0;

	//Stomp Recovery
	stompedTimer = 0;
	stompedFrames = 26;
	
	//Animation Speeds
	walkSpd1 = 0.25;
	walkSpd2 = 0.5;
	walkSpd3 = 1;
	walkSpd4 = 1.25;
	walkSpd5 = 1.5;
		
	runSpd1 = 1.5;
	runSpd2 = 1.75;
	runSpd3 = 2;
	runSpd4 = 2.25;
	runSpd5 = 2.5;
		
	fullSpd1 = 3;
	fullSpd2 = 3.5;
	fullSpd3 = 4;
}