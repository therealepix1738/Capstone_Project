if (hit_flash > 0) hit_flash--;

if (state == "dead") exit;

if (!instance_exists(obj_player)) {
	state = "idle"; exit;
}

if (global.level_complete || global.player_dead) {
	exit;
}

if (boss_hp <= 0) {
	boss_defeat();
	global.points += 40000;
	exit;
}

var _hp_frac = clamp(boss_hp / boss_max_hp, 0, 1);
idle_time = lerp(50, 120, _hp_frac);

state_timer--;

switch (state) {

	case "idle":
		if (state_timer <= 0) boss_pick_attack();
	break;

	case "summon":
		if (summon_left > 0) {
			summon_timer--;
			if (summon_timer <= 0) {
				boss_spawn_enemy();
				summon_left--;
				summon_timer = summon_gap;
			}
		}
		else {
			state = "idle";
			state_timer = idle_time;
		}
	break;

	case "beam_track":
	if (obj_player.hidden) {
		state = "idle";
		state_timer = idle_time;
		break;
		}
		var _p = target_point();
		beam_tx = _p[0];
		beam_ty = _p[1];
		beam_update_end();
		if (state_timer <= 0) {
			state = "beam_lock"; state_timer = beam_lock_time;
		}
		break;

	case "beam_lock":
		if (state_timer <= 0) {
			state = "beam_fire";
			state_timer = beam_fire_time;
			beam_hit = false;
			audio_play_sound(attack_beam, 8, false);
		}
		break;

	case "beam_fire":
		if (!beam_hit && !obj_player.hidden
		&& collision_line(bbox_left, bbox_top, beam_ex, beam_ey, obj_player, false, false) != noone) {
			obj_player.player_hp -= obj_game.damage * beam_mult;
			beam_hit = true;
		}
		if (state_timer <= 0) { state = "idle"; state_timer = idle_time; }
		break;

	case "grid_warn":
		if (state_timer <= 0) {
			state = "grid_fire";
			state_timer = grid_fire_time;
			grid_hit = false;
			audio_play_sound(attack_grid, 8, false);
		}
		break;

	case "grid_fire":
		if (!grid_hit && !obj_player.hidden && boss_player_in_grid()) {
			obj_player.player_hp -= obj_game.damage * grid_mult;
			grid_hit = true;
		}
		if (state_timer <= 0) {
			state = "idle"; state_timer = idle_time;
		}
		break;
}