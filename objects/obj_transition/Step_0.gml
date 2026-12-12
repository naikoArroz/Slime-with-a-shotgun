if image_index <= 1 {
	if image_speed = -1 {
		instance_destroy(self)
		
	}
	
}
if instance_exists(obj_camera)
{
	var _cam = obj_camera.camera
	x = camera_get_view_x(_cam) + (camera_get_view_width(_cam) /2)
	y = camera_get_view_y(_cam) + (camera_get_view_height(_cam) / 2)
}else{
	x = room_width/2
	y = room_height/2
}