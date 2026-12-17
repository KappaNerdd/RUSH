//Positions
function scr_RadioPosL() {
	if variable_instance_exists(obj_RadioSide.clickedObj, "startX") {
		obj_RadioSide.clickedObj.startX--;
	}
}

function scr_RadioPosR() {
	if variable_instance_exists(obj_RadioSide.clickedObj, "startX") {
		obj_RadioSide.clickedObj.startX++;
	}
}

function scr_RadioPosU() {
	if variable_instance_exists(obj_RadioSide.clickedObj, "startY") {
		obj_RadioSide.clickedObj.startY--;
	}
}

function scr_RadioPosD() {
	if variable_instance_exists(obj_RadioSide.clickedObj, "startY") {
		obj_RadioSide.clickedObj.startY++;
	}
}


//Scaling
function scr_RadioScaleXLow() {
	if variable_instance_exists(obj_RadioSide.clickedObj, "startXScale") {
		obj_RadioSide.clickedObj.startXScale -= 0.05;
	}
}

function scr_RadioScaleXHigh() {
	if variable_instance_exists(obj_RadioSide.clickedObj, "startXScale") {
		obj_RadioSide.clickedObj.startXScale += 0.05;
	}
}

function scr_RadioScaleYLow() {
	if variable_instance_exists(obj_RadioSide.clickedObj, "startYScale") {
		obj_RadioSide.clickedObj.startYScale -= 0.05;
	}
}

function scr_RadioScaleYHigh() {
	if variable_instance_exists(obj_RadioSide.clickedObj, "startYScale") {
		obj_RadioSide.clickedObj.startYScale += 0.05;
	}
}


//Depth & Alpha
function scr_RadioDepthLow() {
	if obj_RadioSide.clickedObj.depth > -100 {
		obj_RadioSide.clickedObj.depth--;
	}
}

function scr_RadioDepthHigh() {
	if obj_RadioSide.clickedObj.depth < 100 {
		obj_RadioSide.clickedObj.depth++;
	}
}

function scr_RadioAlphaLow() {
	if obj_RadioSide.clickedObj.image_alpha > 0 {
		obj_RadioSide.clickedObj.image_alpha -= 0.01;
	}
}

function scr_RadioAlphaHigh() {
	if obj_RadioSide.clickedObj.image_alpha < 1 {
		obj_RadioSide.clickedObj.image_alpha += 0.01;
	}
}


//Extras
function scr_RadioScrollLow() {
	if obj_RadioSide.clickedObj.scrollSpd > -1 {
		obj_RadioSide.clickedObj.scrollSpd -= 0.05;
	}
}

function scr_RadioScrollHigh() {
	if obj_RadioSide.clickedObj.scrollSpd < 1 {
		obj_RadioSide.clickedObj.scrollSpd += 0.05;
	}
}

function scr_RadioAnitAlias() {
	obj_RadioSide.clickedObj.antiA = !obj_RadioSide.clickedObj.antiA;
}

function scr_RadioBop() {
	if variable_instance_exists(obj_RadioSide.clickedObj, "bop") {
		obj_RadioSide.clickedObj.bop = !obj_RadioSide.clickedObj.bop;
	}
}

function scr_RadioEditBG() {
	obj_RadioManager.showBG = !obj_RadioManager.showBG;
}

function scr_RadioShowCam() {
	obj_RadioManager.showCam = !obj_RadioManager.showCam;
}

function scr_RadioResetCam() {
	obj_RadioHand.newCamX = 0;
	obj_RadioHand.newCamY = 0;
	obj_RadioHand.scrollMult = 1;
}

function scr_RadioLeaveEdit() {
	obj_RadioHand.newCamX = 0;
	obj_RadioHand.newCamY = 0;
	obj_RadioHand.scrollMult = 1;
	instance_destroy(obj_RadioHand);
	instance_destroy(obj_RadioSide);
	instance_destroy(obj_RadioEditButton);
	obj_RadioManager.editMode = false;
	cursor_sprite = -1;
	window_set_cursor(cr_default);
}

function scr_RadioPlayIntro() {
	obj_RadioManager.camTestY = 0;
}