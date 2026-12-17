function scr_RadioAddBG(_sprite, _x, _y, _scroll, _depth, _xScale, _yScale, _alpha, _antiA) {
	var _onePiece = {
		sprName: _sprite, //Sprite's name as a string
		sprPos: [_x, _y], //Sprite's positions
		scroll: _scroll, //Sprite's scroll speed (only Y-axis)
		sprDepth: _depth, //Sprite's Z/depth position (Keep it in the positives to be in front of your character)
		sprScale: [_xScale, _yScale], //Sprite's scales
		sprAlpha: _alpha, //Sprite's alpha/opacity
		pixels: _antiA, //See if sprite should look pixelated
	}
	
	return _onePiece;
}

function scr_RadioAddFG(_sprite, _x, _y, _scroll, _depth, _xScale, _yScale, _alpha, _antiA) {
	var _onePiece = {
		sprName: _sprite, //Sprite's name as a string
		sprPos: [_x, _y], //Sprite's positions
		scroll: _scroll, //Sprite's scroll speed (only Y-axis)
		sprDepth: _depth, //Sprite's Z/depth position (Keep it in the positives to be in front of your character)
		sprScale: [_xScale, _yScale], //Sprite's scales
		sprAlpha: _alpha, //Sprite's alpha/opacity
		pixels: _antiA, //See if sprite should look pixelated
	}
	
	return _onePiece;
}
	
