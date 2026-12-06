if (global.show_exit_prompt) {
	var _cx = display_get_gui_width() / 2,
		_cy = display_get_gui_height() / 2;

	draw_set_alpha(0.6);
	draw_set_color(c_black);
	draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
	draw_set_alpha(1);

	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	draw_text(_cx, _cy - 30, "Quit the game?");

	draw_set_color(c_dkgray);
	draw_rectangle(yes_btn[0], yes_btn[1], yes_btn[2], yes_btn[3], false);
	draw_rectangle(no_btn[0], no_btn[1], no_btn[2], no_btn[3], false);

	draw_set_color(c_white);
	draw_text((yes_btn[0] + yes_btn[2]) / 2, (yes_btn[1] + yes_btn[3]) / 2, "Yes (Y)");
	draw_text((no_btn[0] + no_btn[2]) / 2, (no_btn[1] + no_btn[3]) / 2, "No (N)");

	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
}

if (room != Menu && room != Help && room != LevelSelect) {
	var _mins = floor(global.timer / 60),
		_secs = floor(global.timer mod 60);
	var _s = (_secs < 10 ? "0" : "") + string(_secs);

	var _hx = 16,
		_hy = 16;

	var _points_w = string_width("Points: 999999");

	draw_set_halign(fa_left);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);

	draw_text(_hx, _hy, "Points: " + string(global.points));
	draw_text(_hx + _points_w + 40, _hy, "Time: " + string(_mins) + ":" + _s);
	var _time_w = string_width("Time: 99:59");

	draw_text(_hx, _hy, "Points: " + string(global.points));
	draw_text(_hx + _points_w + 40, _hy, "Time: " + string(_mins) + ":" + _s);
	draw_text(_hx + _points_w + 40 + _time_w + 40, _hy, "Total deaths: " + string(global.total_deaths));
	

	draw_set_valign(fa_top);
}

if (global.level_complete) {
	var _gw = display_get_gui_width(),
		_gh = display_get_gui_height();
	var _cx = _gw / 2,
		_cy = _gh / 2;

	draw_set_alpha(0.75);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _gw, _gh, false);
	draw_set_alpha(1);
	draw_set_color(c_dkgray);
	draw_rectangle(_cx - 260, _cy - 200, _cx + 260, _cy + 220, false);

	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	var _final = (room == LevelFinal);
	if (_final) {
		draw_set_font(fnt_title);
		draw_set_color(c_yellow);
		draw_text(_cx, _cy - 160, "You win!");
		draw_set_font(-1);
	}
	else {
		draw_text(_cx, _cy - 170, "Level Complete!");
	}
	draw_set_color(c_white);

	var _sw = sprite_get_width(spr_coin);
	var _left = _cx - _sw / 2,
		_top  = _cy - 130;
	var _ox = sprite_get_xoffset(spr_coin),
		_oy = sprite_get_yoffset(spr_coin);

	var _bt = sprite_get_bbox_top(spr_coin),
		_bb = sprite_get_bbox_bottom(spr_coin) + 1;
	var _bh = _bb - _bt;

	gpu_set_fog(true, c_white, 0, 1);
	draw_sprite_ext(spr_coin, 0, _left + _ox, _top + _oy, 1, 1, 0, c_white, 0.25);
	gpu_set_fog(false, c_white, 0, 0);

	var _fill_h = floor(_bh * res_fill);
	if (_fill_h > 0) {
		draw_sprite_part(spr_coin, 0, 0, _bb - _fill_h, _sw, _fill_h,
			_left, _top + _bb - _fill_h);
	}

	var _y = _top + sprite_get_height(spr_coin) + 30;
	draw_text(_cx, _y,      "Coins: " + string(global.coins_collected) + " / " + string(global.coins_total));
	var _mins = floor(global.timer / 60),
		_secs = floor(global.timer mod 60);
	var _s = (_secs < 10 ? "0" : "") + string(_secs);
	draw_text(_cx, _y + 30, "Time: " + string(_mins) + ":" + _s);
	draw_text(_cx, _y + 60, "Points: " + string(global.points));

	draw_set_color(c_gray);
	draw_rectangle(btn_menu[0], btn_menu[1], btn_menu[2], btn_menu[3], false);
	draw_rectangle(btn_next[0], btn_next[1], btn_next[2], btn_next[3], false);

	draw_set_color(c_white);
	draw_text((btn_menu[0] + btn_menu[2]) / 2, (btn_menu[1] + btn_menu[3]) / 2, "Level Select (L)");
	draw_text((btn_next[0] + btn_next[2]) / 2, (btn_next[1] + btn_next[3]) / 2,
		_final ? "Main Menu (Enter)" : "Next Level (Enter)");

	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
}

if (global.player_dead && death_t > 60) {
	var _a  = clamp((death_t - 60) / 30, 0, 1);
	var _gw = display_get_gui_width(),
		_gh = display_get_gui_height();
	var _cx = _gw / 2,
		_cy = _gh / 2;

	draw_set_alpha(0.75 * _a);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _gw, _gh, false);

	draw_set_alpha(_a);
	draw_set_color(c_dkgray);
	draw_rectangle(_cx - 260, _cy - 120, _cx + 260, _cy + 140, false);

	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_red);
	draw_text(_cx, _cy - 80, "You Were Defeated");

	draw_set_color(c_white);
	draw_text(_cx, _cy - 30, "Coins: " + string(global.coins_collected) + " / " + string(global.coins_total));

	draw_set_color(c_gray);
	draw_rectangle(death_btn_retry[0], death_btn_retry[1], death_btn_retry[2], death_btn_retry[3], false);
	draw_rectangle(death_btn_menu[0],  death_btn_menu[1],  death_btn_menu[2],  death_btn_menu[3],  false);

	draw_set_color(c_white);
	draw_text((death_btn_retry[0] + death_btn_retry[2]) / 2, (death_btn_retry[1] + death_btn_retry[3]) / 2, "Retry (R)");
	draw_text((death_btn_menu[0] + death_btn_menu[2]) / 2,   (death_btn_menu[1] + death_btn_menu[3]) / 2,   "Level Select (L)");

	draw_set_alpha(1);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
}