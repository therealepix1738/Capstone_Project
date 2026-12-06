global.show_exit_prompt = false;

global.player_dead = false;

if (room == Level1 || room == Level2 || room == Level3 || room == LevelFinal) {
	global.timer  = 0;
	global.points = 0;
}

global.level_complete = false;

if (room == Level1 || room == Level2 || room == Level3 || room == LevelFinal) {
	global.timer = 0;
	global.points = 0;
	global.coins_collected = 0;
	global.coins_total = instance_number(obj_coin);
}