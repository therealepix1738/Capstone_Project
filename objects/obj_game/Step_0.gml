if (global.show_exit_prompt) {
	var _mx = device_mouse_x_to_gui(0),
		_my = device_mouse_y_to_gui(0);
	var _cx = display_get_gui_width() / 2,
		_cy = display_get_gui_height() / 2;

	yes_btn = [_cx - 170, _cy + 20, _cx - 20, _cy + 70];
	no_btn  = [_cx + 20,  _cy + 20, _cx + 170, _cy + 70];

	var _click = mouse_check_button_pressed(mb_left);

	if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Y"))
	|| (_click && point_in_rectangle(_mx, _my, yes_btn[0], yes_btn[1], yes_btn[2], yes_btn[3]))) {
		game_end();
	}

	if (keyboard_check_pressed(ord("N"))
	|| (_click && point_in_rectangle(_mx, _my, no_btn[0], no_btn[1], no_btn[2], no_btn[3]))) {
		global.show_exit_prompt = false;
	}
}

if (room != Menu && room != Help && room != LevelSelect && !global.level_complete && !global.player_dead) {
	global.timer += delta_time / 1000000;
}

if (global.level_complete) {
	var _target = (global.coins_total > 0) ? global.coins_collected / global.coins_total : 1;
	res_fill = min(_target, res_fill + 0.01);

	var _gw = display_get_gui_width(),
		_gh = display_get_gui_height();
	var _mx = device_mouse_x_to_gui(0),
		_my = device_mouse_y_to_gui(0);
	var _last = (room == LevelFinal);

	btn_menu = [_gw/2 - 200, _gh/2 + 140, _gw/2 - 20,  _gh/2 + 190];
	btn_next = [_gw/2 + 20,  _gh/2 + 140, _gw/2 + 200, _gh/2 + 190];

	if (res_timer > 0) {
		res_timer--;
	}
	else {
		var _click = mouse_check_button_pressed(mb_left);

		if (keyboard_check_pressed(ord("L"))
		|| (_click && point_in_rectangle(_mx, _my, btn_menu[0], btn_menu[1], btn_menu[2], btn_menu[3]))) {
			leave_level(LevelSelect);
		}
		else if (keyboard_check_pressed(vk_enter)
		|| (_click && point_in_rectangle(_mx, _my, btn_next[0], btn_next[1], btn_next[2], btn_next[3]))) {
			if (_last) {
				leave_level(Menu);
			}
			else {
				var _next = room_next(room);
				leave_level(level_is_unlocked(_next) ? _next : LevelSelect);
			}
		}
	}
}

if (global.player_dead) {
	death_t++;

	var _dw = display_get_gui_width(),
		_dh = display_get_gui_height();
	death_btn_retry = [_dw/2 - 200, _dh/2 + 60, _dw/2 - 20,  _dh/2 + 110];
	death_btn_menu  = [_dw/2 + 20,  _dh/2 + 60, _dw/2 + 200, _dh/2 + 110];

	if (death_t > 90) {
		var _dmx = device_mouse_x_to_gui(0),
			_dmy = device_mouse_y_to_gui(0);
		var _dclick = mouse_check_button_pressed(mb_left);

		if (keyboard_check_pressed(ord("R")) || keyboard_check_pressed(vk_enter)
		|| (_dclick && point_in_rectangle(_dmx, _dmy, death_btn_retry[0], death_btn_retry[1], death_btn_retry[2], death_btn_retry[3]))) {
			instance_activate_all();
			room_restart();
		}
		else if (keyboard_check_pressed(ord("L"))
		|| (_dclick && point_in_rectangle(_dmx, _dmy, death_btn_menu[0], death_btn_menu[1], death_btn_menu[2], death_btn_menu[3]))) {
			leave_level(LevelSelect);
		}
	}
}

// Blur cursor track effect provided by Google's Gemini AI

if (room == Menu || room == LevelSelect) {
	var _fx = layer_get_fx("Background");

	if (_fx != -1) {
		var _cam = view_camera[0];
		var _cam_x = camera_get_view_x(_cam);
		var _cam_y = camera_get_view_y(_cam);
		var _cam_w = camera_get_view_width(_cam);
		var _cam_h = camera_get_view_height(_cam);

		var _target_x = clamp((mouse_x - _cam_x) / _cam_w, 0, 1);
		var _target_y = clamp((mouse_y - _cam_y) / _cam_h, 0, 1);

		var _smooth = 16;
		var _t = 1 - exp(-_smooth * delta_time / 1000000);

		var _dx = (_target_x - blur_x) * _t;
		var _dy = (_target_y - blur_y) * _t;

		var _max_step = 0.04;
		var _len = point_distance(0, 0, _dx, _dy);
		if (_len > _max_step) {
			_dx *= _max_step / _len;
			_dy *= _max_step / _len;
		}

		blur_x += _dx;
		blur_y += _dy;

		fx_set_parameter(_fx, "g_ZoomBlurCenter", [blur_x, blur_y]);
	}
}