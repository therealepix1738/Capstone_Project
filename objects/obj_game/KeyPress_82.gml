if (global.level_complete || global.show_exit_prompt) {
	exit;
}

if (global.player_dead) {
	exit;
}

if (room == Menu || room == Help || room == LevelSelect) {
	exit;
}

instance_activate_all();
room_restart();