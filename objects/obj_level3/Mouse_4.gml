// Inherit the parent event
event_inherited();

if (level_is_unlocked(Level3)) {
	room_goto(Level3);
}