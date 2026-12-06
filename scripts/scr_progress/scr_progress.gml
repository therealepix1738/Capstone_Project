/*function save_progress() {
	ini_open("progress.ini");
	for (var _i = 0; _i < array_length(global.level_done); _i++) {
		ini_write_real("levels", "done" + string(_i), global.level_done[_i] ? 1 : 0);
	}
	ini_close();
}

function load_progress() {
	ini_open("progress.ini");
	for (var _i = 0; _i < array_length(global.level_done); _i++) {
		global.level_done[_i] = (ini_read_real("levels", "done" + string(_i), 0) == 1);
	}
	ini_close();
}*/
