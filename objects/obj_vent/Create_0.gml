// Inherit the parent event
event_inherited();

link_up    = noone;
link_down  = noone;
link_left  = noone;
link_right = noone;

image_speed = 0;
image_index = 0;
open_timer  = 0;

pulse = function() {
	image_index = 1;
	open_timer  = 20;
};