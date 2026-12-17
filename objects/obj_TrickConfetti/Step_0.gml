moveX += ((horiFloatAmplitude) * sin(horiFloatingOffset)) + xspd;
horiFloatingOffset += horiFloatSpeed;

yspd += grav;	
moveY += yspd;

image_xscale += change;
image_yscale += change;

if dieTimer > 0 {
	dieTimer--;
} else {
	image_alpha -= 0.05;
	
	if image_alpha <= 0 {
		instance_destroy();
	}
}