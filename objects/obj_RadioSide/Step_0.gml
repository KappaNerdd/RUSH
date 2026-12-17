getCharacterControls();

if action3_Key {
	editing = !editing;
}

if editing {
	startX = scr_Approach(startX, 618, 5);
} else {
	startX = scr_Approach(startX, 768, 5);
}

if mouse_check_button_released(mb_left) {
	scr_PlaySound(snd_RadioUnClick);
}