if image_alpha > 0 {
	image_alpha -= 0.01;
} else {
	instance_destroy();
}

image_angle += anglePlus;

y += yspd;