function enemy_eject_player() {
	if (!solid) {
		return;
	}
	
	if (!instance_exists(obj_player) || obj_player.hidden) {
		return;
	}
	
	if (!place_meeting(x, y, obj_player)) {
		return;
	}

	var _enemy = id;

	with (obj_player) {
		var _left_gap  = x - bbox_left;
		var _right_gap = bbox_right - x;

		var _x_right = _enemy.bbox_right + _left_gap + 1;
		var _x_left  = _enemy.bbox_left  - _right_gap - 1;

		var _first  = (abs(_x_right - x) <= abs(_x_left - x)) ? _x_right : _x_left;
		var _second = (_first == _x_right) ? _x_left : _x_right;

		if (!place_meeting(_first, y, obj_wall) && !place_meeting(_first, y, obj_invisWall)) {
			x = _first;
		}
		else if (!place_meeting(_second, y, obj_wall) && !place_meeting(_second, y, obj_invisWall)) {
			x = _second;
		}
	}
}

function player_is_blocked(_x, _y) {
	return place_meeting(_x, _y, obj_wall)
		|| place_meeting(_x, _y, obj_invisWall);
}

function player_find_free_spot(_x, _y) {
	if (!player_is_blocked(_x, _y)) return [_x, _y];

	for (var _r = 4; _r <= 300; _r += 4) {
		if (!player_is_blocked(_x, _y + _r)) return [_x, _y + _r];
		if (!player_is_blocked(_x + _r, _y)) return [_x + _r, _y];
		if (!player_is_blocked(_x - _r, _y)) return [_x - _r, _y];
		if (!player_is_blocked(_x, _y - _r)) return [_x, _y - _r];
	}
	return [_x, _y];
}

function all_levels_done() {
	for (var _i = 0; _i < array_length(global.level_done); _i++) {
		if (!global.level_done[_i]) return false;
	}
	return true;
}
	
function level_is_unlocked(_room) {
	switch (_room) {
		case Level1:     return true;
		case Level2:     return global.level_done[0];
		case Level3:     return global.level_done[1];
		case LevelFinal: return all_levels_done();
	}
	return true;
}

function array_copy_simple(_arr) {
	var _out = [];
	for (var _i = 0; _i < array_length(_arr); _i++) {
		array_push(_out, _arr[_i]);
	}
	return _out;
}

function array_shuffle_simple(_arr) {
	for (var _i = array_length(_arr) - 1; _i > 0; _i--) {
		var _j = irandom(_i);
		var _tmp = _arr[_i];
		_arr[_i] = _arr[_j];
		_arr[_j] = _tmp;
	}
	return _arr;
}

function draw_text_readable(_x, _y, _str, _maxw = 700, _sep = -1) {
	
	var _o = 2;
	draw_set_color(c_black);
	for (var _dx = -_o; _dx <= _o; _dx += _o) {
		for (var _dy = -_o; _dy <= _o; _dy += _o) {
			if (_dx != 0 || _dy != 0) draw_text_ext(_x + _dx, _y + _dy, _str, _sep, _maxw);
		}
	}
	draw_set_color(c_white);
	draw_text_ext(_x, _y, _str, _sep, _maxw);
}
