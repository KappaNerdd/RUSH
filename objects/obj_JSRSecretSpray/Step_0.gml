if !alive {
	if doneTimer > 0 {
		doneTimer--;
		
		yspd -= 0.25;
		y += yspd;
	}
}