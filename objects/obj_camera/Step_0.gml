 
if (instance_exists(obj_player)) {
	
    var target_x = obj_player.x - (cam_width / 2)
    var target_y = obj_player.y - (cam_height / 2)
    
    target_x = clamp(target_x, 0, room_width - cam_width)
    target_y = clamp(target_y, 0, room_height - cam_height)

	var cur_x = camera_get_view_x(camera)
    var cur_y = camera_get_view_y(camera)
    
    var smooth_x = lerp(cur_x, target_x, 0.2)
    var smooth_y = lerp(cur_y, target_y, 0.2)
    
	camera_set_view_pos(camera, smooth_x, smooth_y)
}

if instance_exists(obj_player){
	shoots = obj_player.shoots
	maxforce = obj_player.maxforce
	force = obj_player.force
}