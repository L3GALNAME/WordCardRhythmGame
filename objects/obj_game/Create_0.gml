/// @description Set up game
window_enable_borderless_fullscreen(true);

#region Scaling
	ideal_width = 640;
	ideal_height = 360;
	
	var w = display_get_width();
	var h = display_get_height();
	
	//var w = 2560;
	//var h = 1440;
	
	global.aspect = w / h;

	if(w < h) {
		ideal_height = round(ideal_width / global.aspect);
	} else {
		ideal_width = round(ideal_height * global.aspect);
	}
	
	// Check for odd number
	if(ideal_width mod 2 = 1) {
		ideal_width++;
	}

	if(ideal_height mod 2 = 1) {
		ideal_height++;
	}
	
	if (ideal_width > 640) {
		room_set_width(rm_play, ideal_width);
	}
#endregion

//Window
fullscreen = false;
var screenW = ideal_width;
var screenH = ideal_height;

window_set_rectangle(0, 0, screenW, screenH);
display_set_gui_size(screenW, screenH);
application_surface_draw_enable(false);
window_center();

// Mouse Position
winMouse = [0, 0];
//// Relation to the room
rmMouse = [0, 0];
function roomMouse_get_pos(rx, ry) {
	rmMouse[0] = camera_get_view_x(global.camera) + rx;
	rmMouse[1] = camera_get_view_y(global.camera) + ry;
}

#region Game Variables
	global.ScaleStyle = false;
	global.rounds = 0;
	global.sets = 0;
#endregion

room = rm_play;