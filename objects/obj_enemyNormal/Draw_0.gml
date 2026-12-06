draw_self();

var _cx = (bbox_left + bbox_right) / 2,
	_cy = (bbox_top + bbox_bottom) / 2;

	
var _w = 50,
	_y = bbox_bottom + 6;

var _is_down = (sprite_index == spr_enemyNormalDown);
var _bar_frac = _is_down
	? 1 - clamp(countdown / reboot, 0, 1)
	: enemy_hp / enemy_max_hp;

if (!fading) {
	if (_is_down || enemy_hp < enemy_max_hp || bar_linger > 0) {
		draw_healthbar(_cx - _w/2, _y, _cx + _w/2, _y + 6,
			_bar_frac * 100,
			c_black, c_red, c_lime, 0, true, true);
	}

	if (sprite_index == spr_enemyNormalDown) {
		var _frac = clamp(countdown / reboot, 0, 1),
			_r = 20;

		draw_set_alpha(0.6);
		draw_set_color(c_black);
		draw_circle(_cx, _cy, _r + 3, false);
		draw_set_alpha(1);

		var _steps = max(1, ceil(40 * _frac));
		draw_set_color(c_aqua);
		draw_primitive_begin(pr_trianglefan);
		draw_vertex(_cx, _cy);
		for (var i = 0; i <= _steps; i++) {
			var _ang = 90 - 360 * _frac * (i / _steps);
			draw_vertex(_cx + lengthdir_x(_r, _ang), _cy + lengthdir_y(_r, _ang));
		}
		draw_primitive_end();

		draw_set_color(c_white);
		draw_circle(_cx, _cy, _r + 3, true);
	}
}

draw_set_color(c_white);