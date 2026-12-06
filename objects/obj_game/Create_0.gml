game_set_speed(60, gamespeed_fps);

if (!variable_global_exists("level_done")) {
	global.level_done = [false, false, false];
	//load_progress();
}

if (!variable_global_exists("total_deaths")) {
	global.total_deaths = 0;
}

global.show_exit_prompt = false;

global.timer = 0;
global.points = 0;

res_timer = 0;

btn_menu = [0, 0, 0, 0];
btn_next = [0, 0, 0, 0];

blur_x = 0.5;
blur_y = 0.5;

global.level_complete = false;
global.coins_total = 0;
global.coins_collected = 0;

res_fill = 0;

complete_level = function() {
	if (global.level_complete) exit;

	switch (room) {
		case Level1: global.level_done[0] = true; break;
		case Level2: global.level_done[1] = true; break;
		case Level3: global.level_done[2] = true; break;
	}
	//save_progress();

	global.level_complete = true;
	res_fill = 0;
	res_timer = 30;

	instance_deactivate_object(obj_player);
	instance_deactivate_object(obj_enemyNormal);
	instance_deactivate_object(obj_enemyBig);
	instance_deactivate_object(obj_blasterBolt);
};

leave_level = function(_target) {
	instance_activate_all();
	global.level_complete = false;
	room_goto(_target);
};

global.player_dead = false;
death_t = 0;
death_btn_retry = [0, 0, 0, 0];
death_btn_menu = [0, 0, 0, 0];

show_death = function() {
	if (global.player_dead || global.level_complete) exit;
	global.player_dead = true;
	global.total_deaths++;
	death_t = 0;
	instance_deactivate_object(obj_enemyNormal);
	instance_deactivate_object(obj_enemyBig);
	instance_deactivate_object(obj_blasterBolt);
};