//Get camera target coords
if following != noone {
	if instance_exists(following) {
		finalCamX = floor(following.x);
		finalCamY = floor(following.y);
	}
}
