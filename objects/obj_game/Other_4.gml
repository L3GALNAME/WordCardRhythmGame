/// @description Prepare room
switch room {
	case rm_play:
		instance_create_layer(0, 0, "Important", obj_chartHandler);
	break;
}