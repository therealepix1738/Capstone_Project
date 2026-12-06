enemy_max_hp = obj_game.max_hp * 2;
enemy_hp = enemy_max_hp;

summoned   = false;
fading     = false;
fade_alpha = 1;

reboot = 600;
countdown = 0;

bar_linger = 0;
bar_alpha = 0;

if (room != Help) {
	_h_speed = 1;

	sight_range = 300;
	fov = 60;
	facing_dir = 0;
}

solid = true;
contact_damage = 6;
contact_interval = 15;
contact_timer = contact_interval;

fire_cooldown = 0;
fire_delay = 60;
sight_range = 500;
bolt_offset_y = 116;

damage_mult = 1.2;

blaster_pitch = 0.25;