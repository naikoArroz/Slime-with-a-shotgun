if !layer_get_visible(layer) exit;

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
		var _tr = instance_create_depth(x,y, depth, obj_transition)
		_tr.trm = rmmenu
	}
	
}else{
	image_xscale = lerp(image_xscale, 1, 0.15)
	image_yscale = lerp(image_yscale, 1, 0.15)
}

var _cam = obj_camera.camera
var _x = camera_get_view_x(_cam)
var _y = camera_get_view_y(_cam)
var _w = camera_get_view_width(_cam)
var _h = camera_get_view_height(_cam)

x = (_x + (_w/2)) 
if global.pause
{
	y = (_y + (_h/2)) + 60
}
if global.gameover {
	y = (_y + (_h/2)) - 20	
}


y = wave(y+3, y-3, 4)