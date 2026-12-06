if (muted == false) {
	audio_master_gain(0);
	muted = true;
}
else {
	audio_master_gain(1);
	muted = false;
}