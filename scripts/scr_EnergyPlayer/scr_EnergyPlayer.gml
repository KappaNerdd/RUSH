function scr_EnergyPlayer(_amount = 10, _person = global.PlayerID) {
	if _person != "both" {
		if !_person.rushMode {
			if _person.boostEnergy < _person.maxBoostEnergy {
				_person.boostEnergy += _amount;
				
				if _person.boostEnergy + _amount >= _person.maxBoostEnergy {
					_person.rushMode = true;
					obj_SFXManager.rushModeGain = true;
				}
			} else {
				if _amount > 0 {
					_person.rushMode = true;
					obj_SFXManager.rushModeGain = true;
				} else {
					_person.boostEnergy += _amount;
				}
			}
		} else {
			if _amount >= 0 {
				_person.rushModeTimer = _person.rushModeFrames;
				obj_SFXManager.rushModeTrick = true;
			} else {
				_person.rushModeTimer = 0;
				_person.boostEnergy = 200;
			}
		}
	} else {
		if !global.PlayerID.rushMode {
			if global.PlayerID.boostEnergy < global.PlayerID.maxBoostEnergy {
				global.PlayerID.boostEnergy += _amount;
				
				if global.PlayerID.boostEnergy + _amount >= global.PlayerID.maxBoostEnergy {
					global.PlayerID.rushMode = true;
					obj_SFXManager.rushModeGain = true;
				}
			} else {
				if _amount > 0 {
					global.PlayerID.rushMode = true;
					obj_SFXManager.rushModeGain = true;
				} else {
					global.PlayerID.boostEnergy += _amount;
				}
			}
		} else {
			if _amount >= 0 {
				global.PlayerID.rushModeTimer = global.PlayerID.rushModeFrames;
				obj_SFXManager.rushModeTrick = true;
			} else {
				global.PlayerID.rushModeTimer = 0;
				global.PlayerID.boostEnergy = 200;
			}
		}
		
		if global.PartnerID != noone {
			if !global.PartnerID.rushMode {
				if global.PartnerID.boostEnergy < global.PartnerID.maxBoostEnergy {
					global.PartnerID.boostEnergy += _amount;
					
					if global.PartnerID.boostEnergy + _amount >= global.PartnerID.maxBoostEnergy {
						global.PartnerID.rushMode = true;
						obj_SFXManager.rushModeGain = true;
					}
				} else {
					if _amount > 0 {
						global.PartnerID.rushMode = true;
						obj_SFXManager.rushModeGain = true;
					} else {
						global.PartnerID.boostEnergy += _amount;
					}
				}
			} else {
				if _amount >= 0 {
					global.PartnerID.rushModeTimer = global.PartnerID.rushModeFrames;
					obj_SFXManager.rushModeTrick = true;
				} else {
					global.PartnerID.rushModeTimer = 0;
					global.PartnerID.boostEnergy = 200;
				}
			}
		}
	}
}

function scr_SetEnergyPlayer(_amount = 100, _person = global.PlayerID) {
	if _person != "both" {
		if !_person.rushMode {
			_person.boostEnergy = _amount;
			
			if _amount >= _person.maxBoostEnergy {
				_person.rushMode = true;
				obj_SFXManager.rushModeGain = true;
			}
		} else {
			if _amount >= 0 {
				_person.rushModeTimer = _person.rushModeFrames;
				obj_SFXManager.rushModeTrick = true;
			} else {
				_person.rushModeTimer = 0;
				_person.boostEnergy = 200;
			}
		}
	} else {
		if !global.PlayerID.rushMode {
			global.PlayerID.boostEnergy = _amount;
			
			if _amount >= global.PlayerID.maxBoostEnergy {
				global.PlayerID.rushMode = true;
				obj_SFXManager.rushModeGain = true;
			}
		} else {
			if _amount >= 0 {
				global.PlayerID.rushModeTimer = global.PlayerID.rushModeFrames;
				obj_SFXManager.rushModeTrick = true;
			} else {
				global.PlayerID.rushModeTimer = 0;
				global.PlayerID.boostEnergy = 200;
			}
		}
		
		if global.PartnerID != noone {
			if !global.PartnerID.rushMode {
				global.PartnerID.boostEnergy = _amount;
				
				if _amount >= global.PartnerID.maxBoostEnergy {
					global.PartnerID.rushMode = true;
					obj_SFXManager.rushModeGain = true;
				}
			} else {
				if _amount >= 0 {
					global.PartnerID.rushModeTimer = global.PartnerID.rushModeFrames;
					obj_SFXManager.rushModeTrick = true;
				} else {
					global.PartnerID.rushModeTimer = 0;
					global.PartnerID.boostEnergy = 200;
				}
			}
		}
	}
}
