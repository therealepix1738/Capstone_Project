if (other.image_index == 0 && !hidden) {
	player_hp -= other.damage;
	instance_destroy(other);
}