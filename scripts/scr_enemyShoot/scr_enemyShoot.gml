function enemy_update_shooting() {
	if (fire_cooldown > 0) fire_cooldown--;

	if (!instance_exists(obj_player) || obj_player.hidden) return;

	var _dir = sign(_h_speed);
	if (_dir == 0) {
		return;
	}

	var _by = y - bolt_offset_y;
	var _dx = obj_player.x - x;

	if (sign(_dx) != _dir || abs(_dx) > sight_range) {
		return;
	}

	if (_by < obj_player.bbox_top || _by > obj_player.bbox_bottom) {
		return;
	}

	if (collision_line(x, _by, obj_player.x, _by, obj_wall, false, true)
	 || collision_line(x, _by, obj_player.x, _by, obj_invisWall, false, true)
	 || collision_line(x, _by, obj_player.x, _by, obj_door1, false, true)) return;

	if (fire_cooldown > 0) {
		return;
	}
	
	fire_cooldown = fire_delay;

	var _sx = (_dir == 1) ? bbox_right + 8 : bbox_left - 8;

	var _bolt = instance_create_depth(_sx, _by, -100, obj_blasterBolt);
	var _snd = audio_play_sound(blaster, 5, false);
	audio_sound_pitch(_snd, blaster_pitch);
	_bolt.speed        = 16 * _dir;
	_bolt.image_xscale = -_dir;
	_bolt.image_index  = 0;
	_bolt.damage       = obj_game.damage * damage_mult;
}