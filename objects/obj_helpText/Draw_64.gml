var _cam = view_camera[0];
var _gw  = display_get_gui_width(),
	_gh  = display_get_gui_height();
var _sx  = _gw / camera_get_view_width(_cam);
var _sy  = _gh / camera_get_view_height(_cam);

var _margin = 16;

draw_set_font(fnt_help);

for (var _i = 0; _i < array_length(labels); _i++) {
	var _l = labels[_i];

	var _text = _l.text;
	if (_l.alt != "" && instance_exists(obj_player) && obj_player.state == "vent") _text = _l.alt;

	var _w = min(_l.w * _sx, _gw - _margin * 2);

	var _tw = string_width_ext(_text, -1, _w);
	var _th = string_height_ext(_text, -1, _w);

	var _gx = (_l.x - camera_get_view_x(_cam)) * _sx;
	var _gy = (_l.y - camera_get_view_y(_cam)) * _sy;

	if (_l.h == fa_center) {
		_gx = clamp(_gx, _margin + _tw / 2, _gw - _margin - _tw / 2);
	}
	else if (_l.h == fa_left) {
		_gx = clamp(_gx, _margin, _gw - _margin - _tw);
	}

	if (_l.v == fa_top) {
		_gy = clamp(_gy, _margin, _gh - _margin - _th);
	}
	else if (_l.v == fa_bottom) {
		_gy = clamp(_gy, _margin + _th, _gh - _margin);
	}

	draw_set_halign(_l.h);
	draw_set_valign(_l.v);
	draw_text_readable(_gx, _gy, _text, _w);
}

draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);