var _space = keyboard_check_pressed(vk_space);

if (state == "normal") {
	if (_space) {
		var _vent = instance_place(x, y, obj_vent);
		if (_vent != noone) {
			_vent.pulse();
			state = "vent";
			audio_play_sound(vent, 5, false);
			hidden = true;
			visible = false;
			current_vent = _vent;
			vent_request = "";
			x = _vent.x;
			y = _vent.y;
			show_vent_arrows();
		}
	}
}
else if (state == "vent") {
	if (_space) {
		var _spot = player_find_free_spot(current_vent.x, current_vent.y + vent_exit_offset);
		x = _spot[0];
		y = _spot[1];

		state = "normal";
		audio_play_sound(vent, 5, false);
		hidden = false;
		visible = true;
		current_vent.pulse();
		current_vent = noone;
		clear_vent_arrows();
	}
	else {
		if (keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up))    vent_request = "up";
		if (keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down))  vent_request = "down";
		if (keyboard_check_pressed(ord("A")) || keyboard_check_pressed(vk_left))  vent_request = "left";
		if (keyboard_check_pressed(ord("D")) || keyboard_check_pressed(vk_right)) vent_request = "right";

		if (vent_request != "") {
			var _target = noone;
			switch (vent_request) {
				case "up":    _target = current_vent.link_up;    break;
				case "down":  _target = current_vent.link_down;  break;
				case "left":  _target = current_vent.link_left;  break;
				case "right": _target = current_vent.link_right; break;
			}
			vent_request = "";

			if (instance_exists(_target)) {
				current_vent = _target;
				x = _target.x;
				y = _target.y;
				show_vent_arrows();
			}
		}
	}
}

if (leftCooldown > 0) {
	leftCooldown--;
}
if (rightCooldown > 0) {
	rightCooldown--;
}

if (mouse_check_button_pressed(mb_left) && leftCooldown <= 0 && state == "normal") {
	leftCooldown = fire_delay;
	audio_play_sound(blaster, 5, false);
	var _bolt
	if (image_xscale == 1) {
		_bolt = instance_create_depth(x - 60, y - 94, -100, obj_blasterBolt);
		_bolt.speed = -16;
		_bolt.image_xscale = obj_player.image_xscale;
	}
	if (image_xscale == -1) {
		_bolt = instance_create_depth(x + 60, y - 94, -100, obj_blasterBolt);
		_bolt.speed = 16;
		_bolt.image_xscale = obj_player.image_xscale;
	}
	_bolt.image_index = 1;
}

if (mouse_check_button_pressed(mb_right) && rightCooldown <= 0 && state == "normal") {
	rightCooldown = fire_delay;
	audio_play_sound(blaster, 5, false);
	var _bolt
	if (image_xscale == 1) {
		_bolt = instance_create_depth(x - 60, y - 79, -100, obj_blasterBolt);
		_bolt.speed = -16;
		_bolt.image_xscale = obj_player.image_xscale;
	}
	if (image_xscale == -1) {
		_bolt = instance_create_depth(x + 60, y - 79, -100, obj_blasterBolt);
		_bolt.speed = 16;
		_bolt.image_xscale = obj_player.image_xscale;
	}
	_bolt.image_index = 1;
	
}

if (room != Help && player_hp <= 0) {
	instance_destroy();
	exit;
}

if (state == "normal" && player_is_blocked(x, y)) {
	var _spot = player_find_free_spot(x, y);
	x = _spot[0];
	y = _spot[1];
}

var _right = keyboard_check(ord("D")) || keyboard_check(vk_right),
	_left  = keyboard_check(ord("A")) || keyboard_check(vk_left),
	_down  = keyboard_check(ord("S")) || keyboard_check(vk_down),
	_up    = keyboard_check(ord("W")) || keyboard_check(vk_up);

var _h_speed = (_right - _left) * moveSpeed,
	_v_speed = (_down - _up) * moveSpeed;
	
if (state != "normal") {
	_h_speed = 0;
	_v_speed = 0;
}

var _moving = (_h_speed != 0 || _v_speed != 0);
var _sprinting = keyboard_check(vk_shift) && _moving && state == "normal"
              && !sprint_locked && sprint_time > 0;

if (_sprinting) {
	sprint_time--;
	sprint_delay_t = sprint_delay;
	if (sprint_time <= 0) sprint_locked = true;
	_h_speed *= sprint_mult;
	_v_speed *= sprint_mult;
}
else {
	if (sprint_delay_t > 0) sprint_delay_t--;
	else sprint_time = min(sprint_max, sprint_time + sprint_regen);

	if (sprint_locked && sprint_time >= sprint_max * 0.25) sprint_locked = false;
}

sprint_alpha = lerp(sprint_alpha, (sprint_time < sprint_max) ? 1 : 0, 0.15);
	
if (abs(_h_speed) > 0 and abs(_v_speed) > 0) {
	_h_speed /= 1.414;
	_v_speed /= 1.414;
}

var _blockers = [obj_wall, obj_invisWall, obj_door1, obj_door2, obj_door3];

with (obj_enemyNormal) {
	if (solid && !place_meeting(x, y, other)) {
		array_push(_blockers, id);
	}
}

with (obj_enemyBig) {
	if (solid && !place_meeting(x, y, other)) {
		array_push(_blockers, id);
	}
}

with (obj_boss) {
	if (!place_meeting(x, y, other)) {
		array_push(_blockers, id);
	}
}

move_and_collide(_h_speed, _v_speed, _blockers);

if (_h_speed != 0) {
	image_xscale = -sign(_h_speed);
}

if (state == "normal") {
	var _coin = instance_place(x, y, obj_coin);
	if (_coin != noone) {
		global.points += _coin.value;
		global.coins_collected++;
		audio_play_sound(coin_pickup, 5, false);
		instance_destroy(_coin);
	}	
}


if (room == Help or room == Level1 or room == Level2 or room == Level3) {
	var _inst = instance_place(x, y, obj_doorCode1);

	if (_inst != noone) {
		audio_play_sound(door_opened, 5, false);
		instance_destroy(obj_door1);
		instance_destroy(_inst);
	}
}

if (room == Help or room == Level2 or room == Level3) {
	var _inst = instance_place(x, y, obj_doorCode2);

	if (_inst != noone) {
		audio_play_sound(door_opened, 5, false);
		instance_destroy(obj_door2);
		instance_destroy(_inst);
	}
}

if (room == Help or room == Level3) {
	var _inst = instance_place(x, y, obj_doorCode3);

	if (_inst != noone) {
		audio_play_sound(door_opened, 5, false);
		instance_destroy(obj_door3);
		instance_destroy(_inst);
	}
}

if (room == Help) {
	var _fx = layer_get_fx("Background");

	if (_fx != -1) {
	    var _cam = view_camera[0];
	    var _cam_x = camera_get_view_x(_cam);
	    var _cam_y = camera_get_view_y(_cam);
	    var _cam_w = camera_get_view_width(_cam);
	    var _cam_h = camera_get_view_height(_cam);

	    var _norm_x = (x - _cam_x) / _cam_w;
	    var _norm_y = (y - _cam_y) / _cam_h;

	    fx_set_parameter(_fx, "g_ZoomBlurCenter", [_norm_x, _norm_y]);
	}
}

if (player_hp < prev_hp) {
	regen_wait = regen_delay;
}
prev_hp = player_hp;

var _can_regen = (state != "vent");

if (player_hp > 0 && player_hp < player_max_hp) {
	if (regen_wait > 0) {
		regen_wait--;
	}
	else if (_can_regen) {
		player_hp = min(player_max_hp, player_hp + regen_rate);
	}
	prev_hp = player_hp;
}

if (player_hp < player_max_hp) {
	bar_timer = bar_linger;
}
else if (bar_timer > 0) {
	bar_timer--;
}

var _target_alpha = (bar_timer > 0) ? 1 : 0;
bar_alpha = lerp(bar_alpha, _target_alpha, 0.15);