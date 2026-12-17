var _level = scr_SLevelCheck();

#region //Time
	var _time = _level.rankS_Time

	if global.GameTime <= _time { //S-Rank
		global.RankTime = 5;
	} else if global.GameTime > _time && global.GameTime <= _time + 10 { //A-Rank
		global.RankTime = 4;
	} else if global.GameTime > _time + 10 && global.GameTime <= _time + 25 { //B-Rank
		global.RankTime = 3;
	} else if global.GameTime > _time + 25 && global.GameTime <= _time + 45 { //C-Rank
		global.RankTime = 2;
	} else if global.GameTime > _time + 45 && global.GameTime <= _time + 70 { //D-Rank
		global.RankTime = 1;
	} else { //F-Rank
		global.RankTime = 0;
	}
#endregion

#region //Score
	var _score = _level.rankS_Score;
	
	if global.GameScore >= _score { //S-Rank
		global.RankScore = 5;
	} else if global.GameScore < _score && global.GameScore >= _score * 0.8 { //A-Rank
		global.RankScore = 4;
	} else if global.GameScore < _score * 0.8 && global.GameScore >= _score * 0.6 { //B-Rank
		global.RankScore = 3;
	} else if global.GameScore < _score * 0.6 && global.GameScore >= _score * 0.4 { //C-Rank
		global.RankScore = 2;
	} else if global.GameScore < _score * 0.4 && global.GameScore >= _score * 0.2 { //D-Rank
		global.RankScore = 1;
	} else { //F-Rank
		global.RankScore = 0;
	}
#endregion

#region //Rings
	var _rings = _level.rankS_Ring;
	
	if global.Rings >= _rings { //S-Rank
		global.RankRings = 5;
	} else if global.Rings < _rings && global.Rings >= _rings * 0.8 { //A-Rank
		global.RankRings = 4;
	} else if global.Rings < _rings * 0.8 && global.Rings >= _rings * 0.6 { //B-Rank
		global.RankRings = 3;
	} else if global.Rings < _rings * 0.6 && global.Rings >= _rings * 0.4 { //C-Rank
		global.RankRings = 2;
	} else if global.Rings < _rings * 0.4 && global.Rings >= _rings * 0.2 { //D-Rank
		global.RankRings = 1;
	} else { //F-Rank
		global.RankRings = 0;
	}
#endregion

#region //Eggmans
	var _eggman = _level.rankS_Enemy;
	
	if global.EnemyCount >= _eggman { //S-Rank
		global.RankEnemies = 5;
	} else if global.EnemyCount < _eggman && global.EnemyCount >= _eggman * 0.8 { //A-Rank
		global.RankEnemies = 4;
	} else if global.EnemyCount < _eggman * 0.8 && global.EnemyCount >= _eggman * 0.6 { //B-Rank
		global.RankEnemies = 3;
	} else if global.EnemyCount < _eggman * 0.6 && global.EnemyCount >= _eggman * 0.4 { //C-Rank
		global.RankEnemies = 2;
	} else if global.EnemyCount < _eggman * 0.4 && global.EnemyCount >= _eggman * 0.2 { //D-Rank
		global.RankEnemies = 1;
	} else { //F-Rank
		global.RankEnemies = 0;
	}
#endregion

global.Rank = ceil(((global.RankTime + global.RankScore + global.RankRings + global.RankEnemies) / 4) + global.PRank);
