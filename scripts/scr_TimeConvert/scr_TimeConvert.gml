function scr_ConvertHours(_timeVar) {
	return floor(_timeVar / 60) div 3600;
}

function scr_ConvertMinutes(_timeVar) {
	return floor(_timeVar / 60);
}

function scr_ConvertSeconds(_timeVar) {
	return floor(_timeVar) mod 60;
}

function scr_ConvertMilliseconds(_timeVar) {
	return floor((_timeVar - floor(_timeVar)) * 1000);
}

function scr_ConvertTime(_minutes, _seconds, _milliseconds) {
	var _timeString = string_format(_minutes, 2, 0)
	+ ":" + string_format(_seconds, 2, 0)
	+ "." + string_format(_milliseconds, 3, 0);
	
	_timeString = string_replace_all(_timeString, " ", "0");
	
	return _timeString;
}

function scr_ConvertTimeOther(_hours, _minutes, _seconds) {
	var _timeString = string_format(_hours, 3, 0)
	+ ":" + string_format(_minutes, 2, 0)
	+ ":" + string_format(_seconds, 2, 0);
	
	_timeString = string_replace_all(_timeString, " ", "0");
	
	return _timeString;
}