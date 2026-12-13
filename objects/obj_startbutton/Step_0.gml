y = wave(y-0.2, y+0.2, 4)

if hovering() {
	
	if mouse_check_button(mb_left)
	{
		image_xscale = lerp(image_xscale, 0.85, 0.1)
		image_yscale = lerp(image_yscale, 0.85, 0.1)
	}else{
		
		image_xscale = lerp(image_xscale, 1.15, 0.1)
		image_yscale = lerp(image_yscale, 1.15, 0.1)
		
	}
	if mouse_check_button_released(mb_left) && !instance_exists(obj_transition)
	{
		var _tr = instance_create_depth(x,y, depth-999, obj_transition)
		_tr.trm = rm
		// do the btn function	
	}
	
}else{
	image_xscale = lerp(image_xscale, 1, 0.15)
	image_yscale = lerp(image_yscale, 1, 0.15)
}

// ADD WAVE SCRIPT 