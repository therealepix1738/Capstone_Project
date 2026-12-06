boss_max_hp = obj_game.max_hp * 12;
boss_hp     = boss_max_hp;
state       = "idle";
state_timer = 120;
idle_time   = 90;
last_attack = -1;
hit_flash   = 0;

damage_mult = 1.6;

wave_normal_y = [160, 320, 480, 640, 800];
wave_big_y    = [224, 512, 800];
big_clear     = 100;
wave_spawns   = [];

wave_size = 5;
summon_gap = 45;
big_chance = 0.6;
big_clear  = 70;
summon_offset = 48;
summon_left = 0;
summon_timer = 0;

beam_track_time = 75;
beam_lock_time = 40; 
beam_fire_time = 15;
beam_extend = 0;
beam_mult = damage_mult;
beam_tx = 0; beam_ty = 0; beam_ex = 0; beam_ey = 0;
beam_hit = false;

grid_size = 64;
grid_warn_time = 90;
grid_fire_time = 20;
grid_mult = damage_mult;
grid_row = 0; grid_col = 0;
grid_hit = false;



target_point = function() {
	return [(obj_player.bbox_left + obj_player.bbox_right) / 2,
	        (obj_player.bbox_top  + obj_player.bbox_bottom) / 2];
};

beam_update_end = function() {
	var _ang = point_direction(bbox_left, bbox_top, beam_tx, beam_ty);
	var _len = point_distance(bbox_left, bbox_top, beam_tx, beam_ty) + beam_extend;
	beam_ex = bbox_left + lengthdir_x(_len, _ang);
	beam_ey = bbox_top  + lengthdir_y(_len, _ang);
};

boss_player_in_grid = function() {
	var _top = grid_row * grid_size;
	var _lft = grid_col * grid_size;
	var _row_hit = (obj_player.bbox_bottom >= _top) && (obj_player.bbox_top  < _top + grid_size);
	var _col_hit = (obj_player.bbox_right  >= _lft) && (obj_player.bbox_left < _lft + grid_size);
	return _row_hit || _col_hit;
};

boss_build_wave = function() {
	var _spawns = [];
	var _safe_y = wave_normal_y[irandom(array_length(wave_normal_y) - 1)];   // lane left open for the player

	var _can_place = function(_spawns, _safe_y, _y, _is_big, _clear) {
		if (abs(_y - _safe_y) < (_is_big ? _clear : 1)) return false;
		for (var _i = 0; _i < array_length(_spawns); _i++) {
			var _s = _spawns[_i];
			var _d = abs(_s[1] - _y);
			if (_d < 1) return false;
			if ((_is_big || _s[2]) && _d < _clear) return false;
		}
		return true;
	};


	var _bigs = array_shuffle_simple(array_copy_simple(wave_big_y));
	for (var _i = 0; _i < array_length(_bigs); _i++) {
		if (random(1) < big_chance && _can_place(_spawns, _safe_y, _bigs[_i], true, big_clear)) {
			array_push(_spawns, [obj_enemyBig, _bigs[_i], true]);
		}
	}
	
	var _norms = array_shuffle_simple(array_copy_simple(wave_normal_y));
	for (var _i = 0; _i < array_length(_norms); _i++) {
		if (_can_place(_spawns, _safe_y, _norms[_i], false, big_clear)) {
			array_push(_spawns, [obj_enemyNormal, _norms[_i], false]);
		}
	}

	wave_spawns = array_shuffle_simple(_spawns);
};

boss_spawn_enemy = function() {
	var _s = wave_spawns[array_length(wave_spawns) - summon_left];

	var _e = instance_create_layer(bbox_left - summon_offset, _s[1], "Summons", _s[0]);
	audio_play_sound(attack_summon, 5, false);
	_e.summoned = true;
	_e._h_speed = -abs(_e._h_speed);
};

boss_pick_attack = function() {
	var _hidden = instance_exists(obj_player) && obj_player.hidden;

	// 0 = summon, 1 = beam, 2 = grid
	var _options = _hidden ? [0, 2] : [0, 1, 2];


	if (array_length(_options) > 2) {
		var _filtered = [];
		for (var _i = 0; _i < array_length(_options); _i++) {
			if (_options[_i] != last_attack) array_push(_filtered, _options[_i]);
		}
		_options = _filtered;
}

	var _a = _options[irandom(array_length(_options) - 1)];
	last_attack = _a;

	switch (_a) {
		case 0:
			state = "summon";
			boss_build_wave();
			summon_left  = array_length(wave_spawns);
			summon_timer = 0;
		break;

		case 1:
			state = "beam_track";
			state_timer = beam_track_time;
		break;

		case 2:
			if (_hidden) {
				grid_row = irandom_range(1, floor(room_height / grid_size) - 2);
				grid_col = irandom_range(1, floor(room_width  / grid_size) - 2);
			}
			else {
				var _p = target_point();
				grid_row = floor(_p[1] / grid_size);
				grid_col = floor(_p[0] / grid_size);
			}
			state = "grid_warn";
			state_timer = grid_warn_time;
		break;
	}
};

boss_defeat = function() {
	audio_play_sound(boss_downed, 10, false);
	state = "dead";

	var _d = instance_create_layer(x, y, "Instances", obj_bossDead);
	_d.image_xscale = image_xscale;

	with (obj_enemyNormal) { if (summoned) fading = true; }
	with (obj_enemyBig)    { if (summoned) fading = true; }

	var _my = (bbox_top + bbox_bottom) / 2;
	repeat (40) {
		var _cx = x, _cy = _my, _tries = 0;
		do {
			var _ang = random_range(90, 270);
			var _dst = random_range(60, 200);
			_cx = x + lengthdir_x(_dst, _ang);
			_cy = _my + lengthdir_y(_dst, _ang);
			_tries++;
		} until (_tries >= 40 || (!position_meeting(_cx, _cy, obj_wall) && !position_meeting(_cx, _cy, obj_invisWall)));
		instance_create_layer(_cx, _cy, "Instances", obj_coin);
	}
	global.coins_total += 40;

	instance_destroy();
};