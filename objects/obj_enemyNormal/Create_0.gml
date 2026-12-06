enemy_max_hp = obj_game.max_hp;
enemy_hp = enemy_max_hp;

reboot = 600;
countdown = 0;

summoned   = false;
fading     = false;
fade_alpha = 1;

bar_linger = 0;
bar_alpha = 0;

if (room != Help) {
	_h_speed = 2;
	
	sight_range = 300;
	fov = 60;
	facing_dir = 0;
}

solid = true;
contact_damage = 6;
contact_interval = 15;
contact_timer = contact_interval;

fire_cooldown = 0;
fire_delay = 45;
sight_range = 500;
bolt_offset_y = 90;

damage_mult = 0.8;

blaster_pitch = 1;