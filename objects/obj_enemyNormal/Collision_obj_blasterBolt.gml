if (other.image_index == 1 && sprite_index != spr_enemyNormalDown) {
	enemy_hp -= obj_game.damage;
	instance_destroy(other);
}