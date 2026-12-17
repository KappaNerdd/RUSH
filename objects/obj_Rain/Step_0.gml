yspd += grav;
y += yspd;

if kysTimer > 0 {
	kysTimer--;
} else {
	instance_destroy();
}

