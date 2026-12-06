if (other.object_index == obj_player) exit;

if (variable_instance_exists(other, "enemy_hp") && !other.solid) exit;

instance_destroy();