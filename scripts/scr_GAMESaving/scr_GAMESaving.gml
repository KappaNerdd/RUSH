//Saving Game
function scr_SaveGame(_fileNum = 0) {
	//Save SPEED & ACTION Stage Files
	scr_SaveSPEED(_fileNum);
	
	//Save the File Name
	global.statData.fileName = global.PlayerName;
	
	//Save File Game Time
	global.statData.gameTime = global.PlayerTime;
	
	//Save Player Pos & Room (Big shout out to Peyton Burnham)
	if global.PlayerID != noone && instance_exists(global.PlayerID) {
		global.statData.saveX = global.PlayerID.x;
		global.statData.saveY = global.PlayerID.y;
		global.statData.saveRM = room_get_name(room);
	}
	
	//Save Player Data
	global.statData.playerChar = global.PlayerChar;
	global.statData.playerCost = global.PlayerCostume;
	global.statData.playerSpr = scr_GetCharLife();
	
	//Save Partner Data
	global.statData.partnerChar = global.PartnerChar;
	global.statData.partnerCost = global.PartnerCostume;
	global.statData.partnerSpr = scr_GetCharLife("normal", "p2", global.PartnerChar);
	
	//Save Money, Difficulty, & MIND Status
	global.statData.money = global.Money;
	global.statData.difficulty = global.Difficulty;
	global.statData.mind = global.MIND;
		
	var _json = json_stringify(global.statData, true);
	var _buffer = buffer_create(string_byte_length(_json) + 1, buffer_fixed, 1);
	
	buffer_write(_buffer, buffer_string, _json);
	buffer_save(_buffer, scr_FindSaveFiles(_fileNum));
	buffer_delete(_buffer);
}

//Loading Game
function scr_LoadGame(_fileNum = 0) {
	//Loading thy data
	var _filename = string(scr_FindSaveFiles(_fileNum));
	
	if !file_exists(_filename) {
		exit;
	}
		
	//Load the buffer, get the JSON, delete the buffer from memory
	var _buffer = buffer_load(_filename);
	var _json = buffer_read(_buffer, buffer_string);
	
	buffer_delete(_buffer);
	
	//Unstringify and get the data array
	var _loadArray = json_parse(_json);
	
	//Look through data and find all necessary shit rather than replacin' the whole damn struct
	for(var i = 0; i < array_length(_loadArray); i++) {
		if i < struct_names_count(global.statData) {
			var _saved = _loadArray[i];
			var _current = global.statData[i];
			var _keys = variable_struct_get_names(_saved);
			
			for(var k = 0; k < array_length(_keys); k++) {
				var _key = _keys[k];
				
				variable_struct_set(_current, _key, variable_struct_get(_saved, _key));
			}
		} else {
			array_push(global.statData, _loadArray[i]);
		}
	}
	
	//Transition to correct room. If not, go to fail-safe room. (Like Dogchecks.)
	var _loadRoom = asset_get_index(global.statData.saveRM);
		
	if _loadRoom != -1 {	
		scr_RoomTrans(obj_RoomTransitionSEGALoad, _loadRoom);
	} else {
		
	}
	
	//Set Name & Play Time
	global.PlayerName = global.statData.fileName;
	global.PlayerTime = global.statData.gameTime;
	
	//Set Money, Difficulty, & MIND
	global.Money = global.statData.money;
	global.Difficulty = global.statData.difficulty;
	global.MIND = global.statData.mind;
	
	//Set Player & Partner Variables
	global.SelectedPlayer = global.statData.playerChar;
	global.PlayerChar = global.statData.playerChar;
	global.SelectedCostume = global.statData.playerCost;
	global.PlayerCostume = global.statData.playerCost;
	
	global.SelectedPartner = global.statData.partnerChar;
	global.PartnerChar = global.statData.partnerChar;
	global.SelectedPartCost = global.statData.partnerCost;
	global.PartnerCostume = global.statData.partnerCost;
	
	scr_SetPlayerIDs();
		
	//Set Player Positions
	if global.PlayerID != noone && instance_exists(global.PlayerID) {
		global.PlayerID.x = global.statData.saveX;
		global.PlayerID.y = global.statData.saveY;
	}
	
	//Set Partner Positions
	if global.PartnerID != noone && instance_exists(global.PartnerID) {
		global.PartnerID.x = global.statData.saveX;
		global.PartnerID.y = global.statData.saveY;
	}
}