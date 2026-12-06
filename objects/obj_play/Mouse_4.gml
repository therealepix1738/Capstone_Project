// Inherit the parent event
event_inherited();

var _active = !global.show_exit_prompt;
if (_active && position_meeting(mouse_x, mouse_y, id) && mouse_check_button_pressed(mb_left)) {
	room_goto(LevelSelect);
}