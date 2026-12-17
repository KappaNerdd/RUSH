function scr_SStageCheck() {
	return global.speedStageData[global.S_StageSelected];
}

function scr_SLevelCheck() {
	return global.speedStageData[global.S_StageSelected][global.SpeedSelected];
}

//Find Speed Stage ID
function scr_SpeedStageID(_id) {
	for(var c = 0; c < array_length(global.speedStageData); c++) {
		for(var i = 1; i < array_length(global.speedStageData[c]); i++) {
			if global.speedStageData[c][i].levelID == _id {
				return i;
			}
		}
	}

	return -1;
}

//Check Speed Stage Complete
function scr_SpeedComplete(_id) {
	var _level = scr_SpeedStageID(_id);

	if is_struct(_level) {
		return _level.complete;
	}
}

//Check Speed Stage Rank
function scr_SpeedRank(_id) {
	var _level = scr_SpeedStageID(_id);
	
	if is_struct(_level) {
		return _level.rank;
	}
}

//Check Speed Stage Cassette
function scr_SpeedCassette(_id) {
	var _level = scr_SpeedStageID(_id);

	if is_struct(_level) {
		return _level.musicSecret;
	}
}

//Check Speed Stage Locked
function scr_SpeedIsLocked(_id) {
	var _level = scr_SpeedStageID(_id);

	if is_struct(_level) {
		return _level.locked;
	}
}