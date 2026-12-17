if omega {
	if global.MIND or global.PlayerChar == 0 {
		sprite_index = spr_NewPadOHead;
	} else {
		sprite_index = spr_NewPadOmega;
	}
} else {
	if global.MIND or global.PlayerChar == 0 {
		sprite_index = spr_NewPadNHead;
	} else {
		sprite_index = spr_NewPadNorm;
	}
}