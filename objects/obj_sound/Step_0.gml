if (!audio_is_playing(theme)) {
		audio_stop_all();
		audio_play_sound(theme, 1, true);
}