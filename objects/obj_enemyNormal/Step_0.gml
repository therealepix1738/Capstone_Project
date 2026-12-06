bar_alpha = lerp(bar_alpha, (enemy_hp < enemy_max_hp) ? 1 : 0, 0.15);
if (bar_linger > 0) bar_linger--;

if (sprite_index == spr_enemyNormalDown && countdown < 60) {
	var _on = (countdown mod 10 < 5);
	image_alpha = _on ? 1 : 0.3;
	image_blend = _on ? c_white : c_red;
} else {
	image_alpha = 1;
	image_blend = c_white;
}

if (enemy_hp <= 0 && sprite_index == spr_enemyNormal) {
	sprite_index = spr_enemyNormalDown;
	countdown = reboot;
	solid = false;
	audio_play_sound(enemy_downed, 5, false);
}

if (sprite_index == spr_enemyNormalDown) {
	countdown--;

	if (countdown <= 0) {
		enemy_hp = enemy_max_hp;
		bar_linger = 45;
		sprite_index = spr_enemyNormal;
		solid = true;
		contact_timer = contact_interval;
		
		if (countdown <= 0) {
		enemy_hp = enemy_max_hp;
		sprite_index = spr_enemyNormal;
		solid = true;
		contact_timer = contact_interval;
		enemy_eject_player();
		
		}
	}
}
enemy_eject_player();

if (summoned && !fading) {
	if (sprite_index == spr_enemyNormalDown
	|| place_meeting(x + _h_speed, y, obj_wall)
	|| place_meeting(x + _h_speed, y, obj_invisWall)) {
		fading = true;
		solid  = false;
	}
}

if (room != Help && sprite_index != spr_enemyNormalDown && !fading) {
	var _blocked_by_player = instance_exists(obj_player)
		&& place_meeting(x + _h_speed, y, obj_player)
		&& !obj_player.hidden;

	if (_blocked_by_player) {
		image_xscale = -sign(_h_speed);
		contact_timer--;
		if (contact_timer <= 0) {
			obj_player.player_hp -= contact_damage;
			contact_timer = contact_interval;
		}
	}
	else {
		contact_timer = contact_interval;

		var _hit = instance_place(x + _h_speed, y, obj_solid);

		if (!summoned && _hit != noone && _hit.solid) {
			if (_hit.object_index == object_index
			&& _hit.sprite_index != spr_enemyNormalDown
			&& sign(_hit._h_speed) == -sign(_h_speed)) {
				_hit._h_speed = -_hit._h_speed;
				_hit.image_xscale = -sign(_hit._h_speed);
			}
			_h_speed = -_h_speed;
		}

		x += _h_speed;
		image_xscale = -sign(_h_speed);
	}
	enemy_update_shooting();
}

if (fading) {
	fade_alpha -= 0.04;
	image_alpha = max(fade_alpha, 0);
	if (fade_alpha <= 0) instance_destroy();
}