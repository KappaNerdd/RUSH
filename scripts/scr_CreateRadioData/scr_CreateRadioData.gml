//Main Metadata
function scr_SaveRadioMetadata(_name, _cPos, _cDepth, _cScale, _cBop, _cScroll, _cAlpha, _iPos, _iDepth, _iScale, _iBop, _iScroll, _iAlpha, _nPos, _nScroll, _nAlpha, _bPos, _bAlpha) {
	var _metaArray = [];
	var _metaBullshit = {
		version: "1.0.0",
		name: _name,
		char: {
			pos: _cPos,
			zDepth: _cDepth,
			scale: _cScale,
			bop: _cBop,
			scrollSpd: _cScroll,
			alpha: _cAlpha,
		},
		
		icon: {
			pos: _iPos,
			zDepth: _iDepth,
			scale: _iScale,
			bop: _iBop,
			scrollSpd: _iScroll,
			alpha: _cAlpha
		},
		
		musName: {
			pos: _nPos,
			scrollSpd: _nScroll,
			alpha: _nAlpha
		},
		
		musBPM: {
			pos: _bPos,
			alpha: _bAlpha
		}
	}
	
	array_push(_metaArray, _metaBullshit);
	
	var _data = json_stringify(_metaArray, true);
	var _buffer = buffer_create(string_byte_length(_data) + 1, buffer_fixed, 1);
	
	buffer_write(_buffer, buffer_string, _data);
	buffer_save(_buffer, scr_FindSpecificCRadio(_name) + "/data/metadata.json");
	buffer_delete(_buffer);
}

function scr_LoadRadioMetadata(_name) {
	var _file = scr_FindSpecificCRadio(_name) + "/data/metadata.json";
	
	if !file_exists(_file) {
		exit;
	}
	
	var _buffer = buffer_load(_file);
	var _json = buffer_read(_buffer, buffer_string);
	
	buffer_delete(_buffer);
	
	var _loadArray = json_parse(_json);
	
	if instance_exists(obj_RadioChar) {
		obj_RadioChar.startX = _loadArray[0].char.pos[0];
		obj_RadioChar.startY = _loadArray[0].char.pos[1];
		obj_RadioChar.depth = _loadArray[0].char.zDepth;
		obj_RadioChar.startXScale = _loadArray[0].char.scale[0];
		obj_RadioChar.startYScale = _loadArray[0].char.scale[1];
		obj_RadioChar.bop = _loadArray[0].char.bop;
		obj_RadioChar.scrollSpd = _loadArray[0].char.scrollSpd;
		obj_RadioChar.image_alpha = _loadArray[0].char.alpha;
	}
	
	if instance_exists(obj_RadioIcon) {
		obj_RadioIcon.startX = _loadArray[0].icon.pos[0];
		obj_RadioIcon.startY = _loadArray[0].icon.pos[1];
		obj_RadioIcon.depth = _loadArray[0].icon.zDepth;
		obj_RadioIcon.startXScale = _loadArray[0].icon.scale[0];
		obj_RadioIcon.startYScale = _loadArray[0].icon.scale[1];
		obj_RadioIcon.bop = _loadArray[0].icon.bop;
		obj_RadioIcon.scrollSpd = _loadArray[0].icon.scrollSpd;
		obj_RadioIcon.image_alpha = _loadArray[0].icon.alpha;
	}
	
	if instance_exists(obj_RadioName) {
		obj_RadioName.startY = _loadArray[0].musName.pos;
		obj_RadioName.scrollSpd = _loadArray[0].musName.scrollSpd;
		obj_RadioName.image_alpha = _loadArray[0].musName.alpha;
	}
	
	if instance_exists(obj_RadioBPM) {
		obj_RadioBPM.startX = _loadArray[0].musBPM.pos[0];
		obj_RadioBPM.startY = _loadArray[0].musBPM.pos[1];
		obj_RadioBPM.image_alpha = _loadArray[0].musBPM.alpha;
	}
}


//BG & FG
function scr_SaveRadioBGMetadata(_name, _bullData) {
	var _metaArray = [];
	
	array_push(_metaArray, _bullData);
	
	var _data = json_stringify(_metaArray, true);
	var _buffer = buffer_create(string_byte_length(_data) + 1, buffer_fixed, 1);
	
	buffer_write(_buffer, buffer_string, _data);
	buffer_save(_buffer, scr_FindSpecificCRadio(_name) + "/data/bg_metadata.json");
	buffer_delete(_buffer);
}

function scr_SaveRadioFGMetadata(_name, _bullData) {
	var _metaArray = [];
	
	array_push(_metaArray, _bullData);
	
	var _data = json_stringify(_metaArray, true);
	var _buffer = buffer_create(string_byte_length(_data) + 1, buffer_fixed, 1);
	
	buffer_write(_buffer, buffer_string, _data);
	buffer_save(_buffer, scr_FindSpecificCRadio(_name) + "/data/fg_metadata.json");
	buffer_delete(_buffer);
}
