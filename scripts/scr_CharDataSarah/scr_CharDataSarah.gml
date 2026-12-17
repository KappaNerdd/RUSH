function scr_CharDataSarah() {
	///-----RGB Colors-----///
	charR = 255; 
	charG = 054; 
	charB = 144;
	
	///-----Number Variables-----///
	
	//Angle
	drawAngle = 0;

	//Speed
	acc = 0.07;
	normalAcc = 0.07;
	
	dcc = 0.14;
	fric = 0.07;
	vel = 0;
	max_Speed = 9;
	full_Speed = 14;
	boost_Speed = 16;

	//Jump Speed & Gravity
	grav = 0.225;
	normalGrav = 0.225;
	yspd = 0;
	jspd = 7.25;
	normalJspd = 7.25;
	
	termVel = 25;
	normalTermVel = 25;
	full_TermVel = 45;
	
	backTrickBoost = 8;
	backTrickUpBoost = -5;
	sideTrickBoost = 10;
	fullTrickBoost = 15;
	upTrickBoost = -10;

	//Stomp Recovery
	stompedTimer = 0;
	stompedFrames = 20;
	
	//360 Movement
	acos = 1;
	asin = 0;
	
	//Animation Speeds
	walkSpd1 = 0.25;
	walkSpd2 = 0.4;
	walkSpd3 = 0.75;
	walkSpd4 = 1;
	walkSpd5 = 1.25;
		
	runSpd1 = 1.25;
	runSpd2 = 1.5;
	runSpd3 = 1.75;
	runSpd4 = 2;
	runSpd5 = 2.25;
		
	fullSpd1 = 2.25;
	fullSpd2 = 2.5;
	fullSpd3 = 2.75;
}