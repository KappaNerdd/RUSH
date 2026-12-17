var _text = "<";
var _name = "rad_NoObj";

if editing {
	_text = ">";
}

if clickedObj != noone {
	_name = clickedObj.oName;
}

draw_sprite_ext(spr_TextboxHead, 0, startX - 32, startY + 50, 1, 1, 0, c_white, 1);
draw_text_transformed(startX - 12, startY + 44, _text, 1, 1, 0);

draw_sprite_ext(spr_TextboxHead, 0, startX, startY - 10, 5, 14, 0, c_white, 1);
draw_text_transformed(startX + 16, startY + 8, scr_LocalText(_name), 0.5, 0.5, 0);

//Actual Values
if clickedObj != noone {
	for(var i = 0; i < 7; i++) {
		var _gap = 30;
		var _obj = clickedObj;
		var _value = 0;
		var _valName = "X-Pos";
		
		if _obj != noone {
			switch(i) {
				case 0:
					_value = _obj.startX;
					_valName = "X-Pos";
				break;
				
				case 1:
					_value = _obj.startY;
					_valName = "Y-Pos";
				break;
				
				case 2:
					_value = _obj.depth;
					_valName = "Z-Pos/ Depth";
				break;
				
				case 3:
					_value = _obj.startXScale;
					_valName = "X-Scale";
				break;
				
				case 4:
					_value = _obj.startYScale;
					_valName = "Y-Scale";
				break;
				
				case 5:
					_value = _obj.scrollSpd;
					_valName = "Scroll Spd";
				break;
				
				case 6:
					_value = _obj.image_alpha;
					_valName = "Alpha";
				break;
			}
			
			draw_set_valign(fa_center);
				draw_text_ext_transformed_color(startX + 10, startY + 38 + (_gap * i), scr_LocalText(_valName), -1, 100, 0.5, 0.5, 0, c_white, c_white, c_white, c_white, 1);
			draw_set_valign(fa_top);
			
			draw_set_halign(fa_middle);
				draw_text_ext_transformed_color(startX + 83, startY + 34 + (_gap * i), _value, -1, 100, 0.5, 0.5, 0, c_white, c_white, c_white, c_white, 1);
			draw_set_halign(fa_left);
		}
	}
}