if (room == Menu) {
	global.show_exit_prompt = !global.show_exit_prompt;
}

else if (room == Help or room == LevelSelect) {
	room_goto(Menu);
}

else if (room == Level1 or room == Level2 or room == Level3 or room == LevelFinal) {
	room_goto(LevelSelect);
}