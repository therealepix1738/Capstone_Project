player_hp = obj_game.max_hp;
player_max_hp = player_hp;

prev_hp      = player_hp;
regen_delay  = 180;
regen_rate   = 0.05;
regen_wait   = 0;
bar_linger   = 120;
bar_timer    = 0;
bar_alpha    = 0;

moveSpeed = 4;

fire_delay = 30;

leftCooldown = 0;
rightCooldown = 0;

state = "normal";
hidden = false;
current_vent = noone;
vent_request = "";
arrow_dist = 64;

sprint_max = 180;
sprint_time = sprint_max;
sprint_mult = 1.6;
sprint_regen = 0.5;
sprint_delay = 60;
sprint_delay_t = 0;
sprint_locked = false;
sprint_alpha = 0;

clear_vent_arrows = function() {
	instance_destroy(obj_arrow);
};

show_vent_arrows = function() {
	clear_vent_arrows();
	if (!instance_exists(current_vent)) return;

	var _v  = current_vent;
	var _cx = (_v.bbox_left + _v.bbox_right) / 2;
	var _cy = (_v.bbox_top + _v.bbox_bottom) / 2;

	if (instance_exists(_v.link_up))    instance_create_layer(_cx, _cy - arrow_dist, "GUI_Instances", obj_arrowUp);
	if (instance_exists(_v.link_down))  instance_create_layer(_cx, _cy + arrow_dist, "GUI_Instances", obj_arrowDown);
	if (instance_exists(_v.link_left))  instance_create_layer(_cx - arrow_dist, _cy, "GUI_Instances", obj_arrowLeft);
	if (instance_exists(_v.link_right)) instance_create_layer(_cx + arrow_dist, _cy, "GUI_Instances", obj_arrowRight);
};
vent_exit_offset = 32;