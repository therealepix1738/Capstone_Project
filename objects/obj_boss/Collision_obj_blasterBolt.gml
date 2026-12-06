if (other.image_index == 1 && state != "dead") {
	boss_hp -= obj_game.damage;
	hit_flash = 4;
	instance_destroy(other);
}