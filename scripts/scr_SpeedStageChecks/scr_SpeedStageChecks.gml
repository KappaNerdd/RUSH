function scr_SStageCheck() {
	return global.speedStageData[global.S_StageSelected];
}

function scr_SLevelCheck() {
	return global.speedStageData[global.S_StageSelected][global.SpeedSelected];
}

//Find Speed Stage ID
function scr_SpeedStageID(_id) {
	for(var i = 1; i < array_length(scr_SStageCheck()); i++) {
		if scr_SStageCheck()[i].levelID == _id {
			return i;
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