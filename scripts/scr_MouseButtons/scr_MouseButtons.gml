function scr_CreateGUIButtons(_x, _y, _width, _height, _text, _spr, _follower, _single, _canHold, _scr) {
	var _but = instance_create_depth(-10000, -100, -500, obj_RadioEditButton);
		
	with(_but) {
		butX = _x;
		butY = _y;
		startButX = _x;
		startButY = _y;
		butWidth = _width;
		butHeight = _height;
		butText = _text;
		butSpr = _spr;
		follower = _follower;
		single = _single;
		canHold = _canHold;
		butScr = _scr;
	}
	
	return _but;
}