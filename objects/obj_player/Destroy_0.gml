instance_create_layer(x, y, "GUI_Instances", obj_playerDead);

audio_play_sound(player_downed, 10, false);

if (instance_exists(obj_game)) {
	obj_game.show_death()
}

instance_destroy(obj_arrow);