// Inherit the parent event
event_inherited();

if (instance_exists(obj_player)) {
	obj_player.vent_request = dir;
}