draw_self();

if (bar_alpha > 0.01) {
	var _cx = (bbox_left + bbox_right) / 2,
		_w  = 60,
		_y  = bbox_bottom + 6;

	draw_set_alpha(bar_alpha);
	draw_healthbar(_cx - _w/2, _y, _cx + _w/2, _y + 8,
		(player_hp / player_max_hp) * 100,
		c_black, c_red, c_lime, 0, true, true);
	draw_set_alpha(1);
}

if (sprint_alpha > 0.01) {
	var _bw = 6,
		_bh = 20;
	var _x2 = bbox_left - 6,
		_x1 = _x2 - _bw,
		_y2 = bbox_bottom,
		_y1 = _y2 - _bh;
	var _fy = _y2 - _bh * (sprint_time / sprint_max);

	draw_set_alpha(sprint_alpha);
	draw_set_color(c_black);
	draw_rectangle(_x1 - 1, _y1 - 1, _x2 + 1, _y2 + 1, false);
	draw_set_color(sprint_locked ? c_gray : c_aqua);
	draw_rectangle(_x1, _fy, _x2, _y2, false);
	draw_set_alpha(1);
	draw_set_color(c_white);
}