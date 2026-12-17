#region //Background Elements
	if place_meeting(x, y, obj_RadioBGProp) && !place_meeting(x, y, obj_RadioFGProp) && !place_meeting(x, y, obj_RadioChar) && !place_meeting(x, y, obj_RadioIcon) && !place_meeting(x, y, obj_RadioName) && !place_meeting(x, y, obj_RadioBPM) {
		var _bgPropList = ds_list_create();
		var _bgPropObj = instance_place_list(x, y, obj_RadioBGProp, _bgPropList, false);
		var _lowDepth = 10000;
		var _lowInst = noone;
	
		if _bgPropObj > 0 {
			var _cVal = _bgPropList[| 0].depth;
			var _sDiff = abs(_lowDepth - _cVal);
		
			for(var i = 0; i < _bgPropObj; i++) {
				var _inst = _bgPropList[| i];
		
				if _inst.depth < _lowDepth && (!jump_Key_Held && !mouse_check_button(mb_left)) {
					_lowDepth = _inst.depth;
					checkInst = _inst;
				}
			}
		}
	} else
#endregion

#region //Char & Icon
	if place_meeting(x, y, obj_RadioChar) && !place_meeting(x, y, obj_RadioIcon) && !place_meeting(x, y, obj_RadioFGProp) && !place_meeting(x, y, obj_RadioName) && !place_meeting(x, y, obj_RadioBPM) {
		var _inst = instance_place(x, y, obj_RadioChar);
	
		if !jump_Key_Held && !mouse_check_button(mb_left) {
			checkInst = _inst;
		}
	} else

	if place_meeting(x, y, obj_RadioIcon) && !place_meeting(x, y, obj_RadioFGProp) && !place_meeting(x, y, obj_RadioBPM) {
		var _inst = instance_place(x, y, obj_RadioIcon);
	
		if !jump_Key_Held && !mouse_check_button(mb_left) {
			checkInst = _inst;
		}
	} else
#endregion

#region //Foreground
	if place_meeting(x, y, obj_RadioFGProp) && !place_meeting(x, y, obj_RadioName) && !place_meeting(x, y, obj_RadioBPM) {
		var _fgPropList = ds_list_create();
		var _fgPropObj = instance_place_list(x, y, obj_RadioFGProp, _fgPropList, false);
		var _lowDepth = 1000;
		var _lowInst = noone;
	
		if _fgPropObj > 0 {
			var _cVal = _fgPropList[| 0].depth;
			var _sDiff = abs(_lowDepth - _cVal);
	
			for(var i = 0; i < _fgPropObj; i++) {
				var _inst = _fgPropList[| i];
		
				if _inst.depth < _lowDepth && (!jump_Key_Held && !mouse_check_button(mb_left)) {
					_lowDepth = _inst.depth;
					checkInst = _inst;
				}
			}
		}
	} else 
#endregion

#region //Music Box Name & BPM
	if place_meeting(x, y, obj_RadioName) && !place_meeting(x, y, obj_RadioBPM) {
		var _inst = instance_place(x, y, obj_RadioName);
	
		if !jump_Key_Held && !mouse_check_button(mb_left) {
			checkInst = _inst;
		}
	} else 
	
	if place_meeting(x, y, obj_RadioBPM) {
		var _inst = instance_place(x, y, obj_RadioBPM);
	
		if !jump_Key_Held && !mouse_check_button(mb_left) {
			checkInst = _inst;
		}
	} else
	
	{
		objName = "fs_Empty";
		checkInst = noone;
	}
#endregion