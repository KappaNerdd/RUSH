function scr_ConvertVars(_var, _num0s = 7) {
	var _varString = string_format(_var, _num0s, 0);
	
	_varString = string_replace_all(_varString, " ", "0");
	
	for(var i = string_length(_varString) - 2; i > 1; i -= 3) {
		_varString = string_insert(",", _varString, i);
	}
	
	return _varString;
}