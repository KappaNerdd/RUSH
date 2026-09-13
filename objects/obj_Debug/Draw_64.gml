display_set_gui_size(640, 360);

draw_set_halign(fa_right);
	var _prototype = "";
	var _version = " V0.1.1";

	if global.FPSOn or global.DEBUG {
		draw_text_transformed(640, 0, "SAGE PRE-DEMO" + string(_version), 0.5, 0.5, 0);
		draw_text_transformed(640, 12, "REAL FPS: " + string(fps_real), 0.5, 0.5, 0);
		draw_text_transformed(640, 24, "FPS: " + string(fps), 0.5, 0.5, 0);
	}
draw_set_halign(fa_left);
