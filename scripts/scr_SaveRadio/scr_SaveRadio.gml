function scr_RadioVariable() {
	if global.CustomRadioShow {
		return global.CustomRadios[global.RadioCustChoice];
	} else {
		return global.RadioStations[global.RadioChoice];
	}
}

function scr_SaveRadioCustom() {
	with(obj_RadioChar) {
		scr_SaveRadioMetadata(
			scr_RadioVariable(),
			[startX, startY],
			depth,
			[startXScale, startYScale],
			bop,
			scrollSpd,
			image_alpha,
			[obj_RadioIcon.startX, obj_RadioIcon.startY],
			obj_RadioIcon.depth,
			[obj_RadioIcon.startXScale, obj_RadioIcon.startYScale],
			obj_RadioIcon.bop,
			obj_RadioIcon.scrollSpd,
			obj_RadioIcon.image_alpha,
			obj_RadioName.startY,
			obj_RadioName.scrollSpd,
			obj_RadioName.image_alpha,
			[obj_RadioBPM.startX, obj_RadioBPM.startY],
			obj_RadioBPM.image_alpha
		);
	}
	
	scr_SaveRadioBGMetadata(scr_RadioVariable(), obj_RadioManager.bgDetails);
	scr_SaveRadioFGMetadata(scr_RadioVariable(), obj_RadioManager.fgDetails);
	obj_SFXManager.funkinCheckpoint = true;
}