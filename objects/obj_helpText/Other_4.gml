labels = [];
var _gap = 24;
var _t   = 32;

var _o = instance_find(obj_player, 0);
if (_o != noone) add_label("Use WASD/Arrows to move, hold Shift for a speed boost, M to mute sounds, R to reset a level, F to fullscreen, and Esc to go to the previous sceen",
	(_o.bbox_left + _o.bbox_right) / 2 - _t * 1,
	_o.bbox_bottom + _t * -1,
	fa_center, fa_top, 400);

_o = instance_find(obj_enemyNormal, 0);
if (_o != noone) add_label("Left and Right click to shoot and temporarily stun enemies; in the levels they'll shoot back!",
	(_o.bbox_left + _o.bbox_right) / 2,
	_o.bbox_top - 12 - _t,
	fa_center, fa_bottom, 300);

_o = instance_find(obj_enemyBig, 0);
if (_o != noone) add_label("This larger enemy has twice as much health, and will do more damage",
	(_o.bbox_left + _o.bbox_right) / 2, _o.bbox_bottom + _gap, fa_center, fa_top, 300);

_o = instance_find(obj_vent, 0);
if (_o != noone) add_label("Enter a vent by pressing Space over it; you can hide from enemies but can't heal",
	(_o.bbox_left + _o.bbox_right) / 2 - _t,
	_o.bbox_bottom + 12 - _t * -1.25,
	fa_center, fa_top, 480,
	"Click, or use WASD/arrows to move between vents");

add_label("Collect coins!", 32 - _t * 2, 224 - 12 - _t, fa_left, fa_bottom, 400);

_o = instance_find(obj_doorCode1, 0);
if (_o != noone) {
	add_label("Walking over a door code opens its associated door",
		_o.x - _t * 3,
		min(_o.y - 96, _o.bbox_top - 12) - _t * 3,
		fa_center, fa_bottom, 420);
}

_o = instance_find(obj_back, 0);
if (_o != noone) add_label("Press Esc to go back, or click me!",
	_o.x + _t, _o.y - 12 - _t * 1.5, fa_left, fa_bottom, 400);