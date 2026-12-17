if soundHit {
	if soundTimer > 0 {
		soundTimer--;
	} else {
		soundHit = false;
		soundTimer = soundFrames;
	}
}
