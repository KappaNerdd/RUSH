function scr_ResetSaveStats() {
	//Reset Player Naming
	global.statData.fileName = "fs_Empty";
	
	//Reset Time
	global.statData.gameTime = 0;
	
	//Reset Player Position & Room
	global.statData.saveX = 0;
	global.statData.saveY = 0;
	global.statData.saveRM = "fs_Empty";
	
	//Reset Player & Partner Stats
	global.statData.playerChar = 0;
	global.statData.playerCost = 0;
	global.statData.playerSpr = spr_StageCharNone;
	
	global.statData.partnerChar = 0;
	global.statData.partnerCost = 0;
	global.statData.partnerSpr = spr_StageCharNone;
	
	//Reset Money
	global.statData.money = 0;
	
	//Reset Difficulty
	global.statData.difficulty = 2;
}

function scr_ResetSPEED() {
	for(var c = 0; c < array_length(global.speedStageData); c++) {
		for(var i = 1; i < array_length(global.speedStageData[c]); i++) {
			var _speedData = global.speedStageData[c][i];
			
			//Reset ranks
			_speedData.rank = 0;
			_speedData.rankTime = 0;
			_speedData.rankScore = 0;
			_speedData.rings_Rank = 0;
			_speedData.enemy_Rank = 0;
			
			//Reset stats
			_speedData.totalTime = 0;
			_speedData.gameScore = 0;
			_speedData.rings = 0;
			_speedData.enemies = 0;
			
			//Reset Player Data
			_speedData.player_Char = 0;
			_speedData.player_Sprite = spr_StageCharNone;
			_speedData.player_Costume = 0;
			
			_speedData.player_CharTime = 0;
			_speedData.player_SpriteTime = spr_StageCharNone;
			_speedData.player_CostumeTime = 0;
			
			_speedData.player_CharScore = 0;
			_speedData.player_SpriteScore = spr_StageCharNone;
			_speedData.player_CostumeScore = 0;
			
			_speedData.player_CharRings = 0;
			_speedData.player_SpriteRings = spr_StageCharNone;
			_speedData.player_CostumeRings = 0;
			
			_speedData.player_CharEnemy = 0;
			_speedData.player_SpriteEnemy = spr_StageCharNone;
			_speedData.player_CostumeEnemy = 0;
			
			//Reset Partner Data
			_speedData.partner_Char = 0;
			_speedData.partner_Sprite = spr_StageCharNone;
			_speedData.partner_Costume = 0;
			
			_speedData.partner_CharTime = 0;
			_speedData.partner_SpriteTime = spr_StageCharNone;
			_speedData.partner_CostumeTime = 0;
			
			_speedData.partner_CharScore = 0;
			_speedData.partner_SpriteScore = spr_StageCharNone;
			_speedData.partner_CostumeScore = 0;
			
			_speedData.partner_CharRings = 0;
			_speedData.partner_SpriteRings = spr_StageCharNone;
			_speedData.partner_CostumeRings = 0;
			
			_speedData.partner_CharEnemy = 0;
			_speedData.partner_SpriteEnemy = spr_StageCharNone;
			_speedData.partner_CostumeEnemy = 0;
			
			//Reset checking condition & secrets
			_speedData.complete = false;
			_speedData.musicSecret = false;
		
			for(var j = 0; j < array_length(_speedData.jsrSecrets); j++) {
				_speedData.jsrSecrets[j] = false;
			}
		}
	}
}
	
function scr_ResetFullGame() {
	//Reset Global Shit
	
	//Reset Player Name
	global.PlayerName = "";
	
	//Reset Player Values
	global.SelectedPlayer = 0;
	global.PlayerChar = 0;
	global.SelectedCostume = 0;
	global.PlayerCostume = 0;
	
	//Reset Partner Values
	global.SelectedPartner = 0;
	global.PartnerChar = 0;
	global.SelectedPartCost = 0;
	global.PartnerCostume = 0;
	
	//Restore Both Health to Max
	global.Health = global.MaxHealth;
	global.PHealth = global.PMaxHealth;
	
	//Reset Player IDs & Death Checking
	global.PlayerDead = false;
	global.PlayerID = noone;
	global.SetPlayerID = noone;
	
	//Reset Partner IDs & Death Checking
	global.PartnerDead = false;
	global.PartnerID = noone;
	global.SetPartnerID = noone;
	
	//Reset SPEED Stage Values
	global.S_StageSelected = 0;
	global.SpeedSelected = 1;
	
	//Reset ACTION Stage Values
	global.A_StageSelected = 0;
	global.ActionSelected = 1;
	
	//Reset Respawn Values
	global.RespawnX = 0;
	global.RespawnY = 0;
	
	//Reset Misc Shit
	global.Girly = false;
	global.MIND = false;
	
	
	//Reset Current Save Stats
	scr_ResetSaveStats();
	
	//Reset SPEED Stage Stats
	scr_ResetSPEED();
}
