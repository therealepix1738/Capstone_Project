if (!level_is_unlocked(LevelFinal)) {
	image_index = 3;   // locked frame
	draw_self();
	draw_set_alpha(0.6);
	draw_set_color(c_black);
	draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
	draw_set_alpha(1);
	draw_set_color(c_white);
}
else {
	draw_self();
}