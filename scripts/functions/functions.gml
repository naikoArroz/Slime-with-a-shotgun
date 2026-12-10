function hovering() {
	var _sw = sprite_width / 2
	var _sh = sprite_height / 2
	if point_in_rectangle(mouse_x, mouse_y, x - _sw, y - _sh, x + _sw, y + _sh)
	{
		return true	
	}
}