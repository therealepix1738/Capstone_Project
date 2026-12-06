if (hit_flash > 0) {
	gpu_set_fog(true, c_white, 0, 1);
	draw_self();
	gpu_set_fog(false, c_white, 0, 0);
}
else {
	draw_self();
}

if (state == "grid_warn" || state == "grid_fire") {
	var _g  = grid_size;
	var _rt = grid_row * _g;
	var _cl = grid_col * _g;

	if (state == "grid_warn") {
		draw_set_color(c_red);
		draw_set_alpha((state_timer < 30 && (state_timer mod 6) < 3) ? 0.55 : 0.3);
		draw_rectangle(0, _rt, room_width, _rt + _g, false);
		draw_rectangle(_cl, 0, _cl + _g, room_height, false);
	}
	else {
		var _in = _g * 0.29;

		draw_set_color(c_red);
		draw_set_alpha(0.6);
		draw_rectangle(0, _rt, room_width, _rt + _g, false);
		draw_rectangle(_cl, 0, _cl + _g, room_height, false);

		draw_set_color(c_white);
		draw_set_alpha(1);
		draw_rectangle(0, _rt + _in, room_width, _rt + _g - _in, false);
		draw_rectangle(_cl + _in, 0, _cl + _g - _in, room_height, false);
	}
}

if (state == "beam_track" || state == "beam_lock") {
	var _w = (state == "beam_track") ? 2 : 4;
	draw_set_color(c_red);
	draw_set_alpha((state == "beam_track") ? 0.35 : ((state_timer mod 6 < 3) ? 1 : 0.4));
	draw_line_width(bbox_left, bbox_top, beam_ex, beam_ey, _w);
}
else if (state == "beam_fire") {
	draw_set_color(c_red);
	draw_set_alpha(0.6);
	draw_line_width(bbox_left, bbox_top, beam_ex, beam_ey, 24);
	draw_set_color(c_white);
	draw_set_alpha(1);
	draw_line_width(bbox_left, bbox_top, beam_ex, beam_ey, 10);
}

if (state != "dead") {
	var _w  = 200,
		_cx = (bbox_left + bbox_right) / 2,
		_y  = bbox_top - 24;

	draw_healthbar(_cx - _w/2, _y, _cx + _w/2, _y + 12,
		(boss_hp / boss_max_hp) * 100,
		c_black, c_red, c_orange, 0, true, true);
}

draw_set_alpha(1);
draw_set_color(c_white);