//Find SPEED Stage File
function scr_FindSPEEDFiles(_fileNum = 0) {
	var _dir = working_directory + "/saves/" + string(global.PlayerName) + "/";
	var _filename = _dir + string(global.SpeedDataFile) + ".sav";
	
	return _filename;
}

//SPEED Stage Saving
function scr_SaveSPEED(_fileNum = 0) {
	//Save level info
	var _level = scr_SLevelCheck();
	
	//Only change the stats when not saving the game
	if !instance_exists(obj_SavBox) {
		//Get the life icons from both player & partner
		var _life = scr_GetCharLife();
		var _life2 = scr_GetCharLife("normal", "p2", global.PartnerChar);
			
		if global.MIND {
			_life = scr_GetCharLife();
			_life2 = scr_GetCharLife("normal", "p2", global.PartnerChar);
		}
		
		if global.PartnerChar == 0 {
			_life2 = spr_StageCharNone;
		}
		
		//Indicate that this level has been completed
		_level.complete = true;
			
		//Ensure that if the rank is better than the previous one, it'll change everything no matter what
		if global.Rank > _level.rank {
			//Ranks
			_level.rank = global.Rank;
			_level.rankTime = global.RankTime;
			_level.rankScore = global.RankScore;
			_level.rings_Rank = global.RankRings;
			_level.enemy_Rank = global.RankEnemies;
			
			//Stats
			_level.totalTime = global.GameTime;
			_level.gameScore = global.GameScore;
			_level.rings = global.Rings;
			_level.enemies = global.EnemyCount;
			
			//Player
			_level.player_Char = global.PlayerChar;
			_level.player_Sprite = _life;
			_level.player_Costume = global.PlayerCostume;
			
			_level.player_CharTime = global.PlayerChar;
			_level.player_SpriteTime = _life;
			_level.player_CostumeTime = global.PlayerCostume;
			
			_level.player_CharScore = global.PlayerChar;
			_level.player_SpriteScore = _life;
			_level.player_CostumeScore = global.PlayerCostume;
			
			_level.player_CharRings = global.PlayerChar;
			_level.player_SpriteRings = _life;
			_level.player_CostumeRings = global.PlayerCostume;
			
			_level.player_CharEnemy = global.PlayerChar;
			_level.player_SpriteEnemy = _life;
			_level.player_CostumeEnemy = global.PlayerCostume;
			
			//Partner
			_level.partner_Char = global.PartnerChar;
			_level.partner_Sprite = _life2;
			_level.partner_Costume = global.PartnerCostume;
			
			_level.partner_CharTime = global.PartnerChar;
			_level.partner_SpriteTime = _life2;
			_level.partner_CostumeTime = global.PartnerCostume;
			
			_level.partner_CharScore = global.PartnerChar;
			_level.partner_SpriteScore = _life2;
			_level.partner_CostumeScore = global.PartnerCostume;
			
			_level.partner_CharRings = global.PartnerChar;
			_level.partner_SpriteRings = _life2;
			_level.partner_CostumeRings = global.PartnerCostume;
			
			_level.partner_CharEnemy = global.PartnerChar;
			_level.partner_SpriteEnemy = _life2;
			_level.partner_CostumeEnemy = global.PartnerCostume;
		} else {
			//Check if time is better than the previous
			if global.GameTime < _level.totalTime {
				_level.totalTime = global.GameTime;
				_level.rankTime = global.RankTime;
				
				_level.player_CharTime = global.PlayerChar;
				_level.player_SpriteTime = _life;
				_level.player_CostumeTime = global.PlayerCostume;
				
				_level.partner_CharTime = global.PartnerChar;
				_level.partner_SpriteTime = _life2;
				_level.partner_CostumeTime = global.PartnerCostume;
			}
			
			//Check if score is better than the previous
			if global.GameScore > _level.gameScore {
				_level.gameScore = global.GameScore;
				_level.rankScore = global.RankScore;
				
				_level.player_CharScore = global.PlayerChar;
				_level.player_SpriteScore = _life;
				_level.player_CostumeScore = global.PlayerCostume;
				
				_level.partner_CharScore = global.PartnerChar;
				_level.partner_SpriteScore = _life2;
				_level.partner_CostumeScore = global.PartnerCostume;
			}
			
			//Check if Trinkets are better than the previous
			if global.Rings > _level.rings {
				_level.rings = global.Rings;
				_level.rings_Rank = global.RankRings;
				
				_level.player_CharRings = global.PlayerChar;
				_level.player_SpriteRings = _life;
				_level.player_CostumeRings = global.PlayerCostume;
				
				_level.partner_CharRings = global.PartnerChar;
				_level.partner_SpriteRings = _life2;
				_level.partner_CostumeRings = global.PartnerCostume;
			}
			
			//Check if enemy kill count is better than the previous
			if global.EnemyCount > _level.enemies {
				_level.enemies = global.EnemyCount;
				_level.enemy_Rank = global.RankEnemies;
				
				_level.player_CharEnemy = global.PlayerChar;
				_level.player_SpriteEnemy = _life;
				_level.player_CostumeEnemy = global.PlayerCostume;
				
				_level.partner_CharEnemy = global.PartnerChar;
				_level.partner_SpriteEnemy = _life2;
				_level.partner_CostumeEnemy = global.PartnerCostume;
			}
		}
	}
	
	//Actually make a save file when saving in the OVERWORLD or if you're playing in Freeplay & finishin' a level
	if instance_exists(obj_SavBox) or global.Freeplay {
		var _filterArray = [];
		
		//Make save icon appear to indicate that the game saved in some way
		instance_create_depth(-100, 0, 0, obj_SaveIcon);
		
		//Look through the data 'n' save only the important shit
		for(var c = 0; c < array_length(global.speedStageData); c++) {
			for(var i = 1; i < array_length(global.speedStageData[c]); i++) {
				var _og = global.speedStageData[c][i];
		
				var _newArray = {
					levelID: _og.levelID,
				
					locked: _og.locked,
					complete: _og.complete,
				
					jsrSecrets: _og.jsrSecrets,
					musicSecret: _og.musicSecret,
				
					rank: _og.rank,
					player_Char: _og.player_Char,
					player_Sprite: _og.player_Sprite,
					player_Costume: _og.player_Costume,
					partner_Char: _og.partner_Char,
					partner_Sprite: _og.partner_Sprite,
					partner_Costume: _og.partner_Costume,
				
					rankTime: _og.rankTime,
					totalTime: _og.totalTime,
					player_CharTime: _og.player_CharTime,
					player_SpriteTime: _og.player_SpriteTime,
					player_CostumeTime: _og.player_CostumeTime,
					partner_CharTime: _og.partner_CharTime,
					partner_SpriteTime: _og.partner_SpriteTime,
					partner_CostumeTime: _og.partner_CostumeTime,
				
					rankScore: _og.rankScore,
					gameScore: _og.gameScore,
					player_CharScore: _og.player_CharScore,
					player_SpriteScore: _og.player_SpriteScore,
					player_CostumeScore: _og.player_CostumeScore,
					partner_CharScore: _og.partner_CharScore,
					partner_SpriteScore: _og.partner_SpriteScore,
					partner_CostumeScore: _og.partner_CostumeScore,
				
					rings_Rank: _og.rings_Rank,
					rings: _og.rings,
					player_CharRings: _og.player_CharRings,
					player_SpriteRings: _og.player_SpriteRings,
					player_CostumeRings: _og.player_CostumeRings,
					partner_CharRings: _og.partner_CharRings,
					partner_SpriteRings: _og.partner_SpriteRings,
					partner_CostumeRings: _og.partner_CostumeRings,
				
					enemy_Rank: _og.enemy_Rank,
					enemies: _og.enemies,
					player_CharEnemy: _og.player_CharEnemy,
					player_SpriteEnemy: _og.player_SpriteEnemy,
					player_CostumeEnemy: _og.player_CostumeEnemy,
					partner_CharEnemy: _og.partner_CharEnemy,
					partner_SpriteEnemy: _og.partner_SpriteEnemy,
					partner_CostumeEnemy: _og.partner_CostumeEnemy,
				}
			
				array_push(_filterArray, _newArray);
			}
		}
		
		var _json = json_stringify(_filterArray, true);
		var _buffer = buffer_create(string_byte_length(_json) + 1, buffer_fixed, 1);
	
		buffer_write(_buffer, buffer_string, _json);
		buffer_save(_buffer, scr_FindSPEEDFiles(_fileNum));
		buffer_delete(_buffer);
	}
}
	
//SPEED Stage Loading
function scr_LoadSPEED(_fileNum = 0) {
	//Find the file
	var _filename = scr_FindSPEEDFiles(_fileNum);
	
	//If that shit doesn't exist, kill yourself
	if !file_exists(_filename) {
		exit;
	}
		
	//Load the buffer, get the JSON, delete the buffer from memory
	var _buffer = buffer_load(_filename);
	var _json = buffer_read(_buffer, buffer_string);
	
	buffer_delete(_buffer);
		
	//Unstringify and get the data array
	var _loadArray = json_parse(_json);
	
	//Find IDs for levels 'n' assign data accordingly
	for(var c = 0; c < array_length(_loadArray); c++) {
		for(var i = 1; i < array_length(_loadArray[c]); i++) {
			var _saved = _loadArray[c][i];
			var _index = scr_SpeedStageID(_saved.levelID);

			if _index == -1 {
				continue;
			}

			var _current = global.speedStageData[c][_index];
			var _keys = variable_struct_get_names(_saved);

			for(var k = 0; k < array_length(_keys); k++) {
				var _keyCheck = _keys[k];

				if _keyCheck != "levelID" {
					variable_struct_set(_current, _keyCheck, variable_struct_get(_saved, _keyCheck));
				}
			}
		}
	}
}