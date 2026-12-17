var _camX = camera_get_view_x(view_camera[0]);
var _camY = camera_get_view_y(view_camera[0]);

if distance_to_point(_camX, _camY) < global.CamSafeArea {
	var _frameLimit = sprite_get_number(powers[powerUp][global.MIND + 1]);
	
	if powerFrames < _frameLimit {
		powerFrames += powerAnim;
	} else {
		powerFrames = 0;
	}
	
	scr_Outline();
	draw_self();

	if active {
		draw_sprite_ext(powers[powerUp][global.MIND + 1], powerFrames, x, y, 1, 1, 0, c_white, 1);
		
		if global.MIND {
			draw_sprite_ext(spr_PowerOutlineHead, powerFrames, x, y, 1, 1, 0, c_white, 1);
		}
	}
}