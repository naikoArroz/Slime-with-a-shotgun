 
if (instance_exists(obj_player)) {
	
    var target_x = obj_player.x - (cam_width / 2)
    var target_y = obj_player.y - (cam_height / 2)
	y = target_y 
	x = target_x
}else{
	var target_x = x 
	var target_y = y
}
    target_x = clamp(target_x, 0, room_width - cam_width)
    target_y = clamp(target_y, 0, room_height - cam_height)

	var cur_x = camera_get_view_x(camera)
    var cur_y = camera_get_view_y(camera)
    
   smooth_x = lerp(cur_x, target_x, 0.2)
    smooth_y = lerp(cur_y, target_y, 0.2)
    
	if xshakeamount > 0
	{
		xshakedir += xshakedirspd * irandom_range(0, 8)	
		xshakeamount -= xshakeamountspd
	} else {
		xshakeamount = 0
		xshakedir = 0
	}
	xshake = dsin(xshakedir) * xshakeamount
	
	if yshakeamount > 0
	{
		yshakedir += yshakedirspd * irandom_range(0, 8)	
		yshakeamount -= yshakeamountspd
	} else {
		yshakeamount = 0
		yshakedir = 0
	}
	yshake = dsin(yshakedir) * yshakeamount
	
	var _smt_x = smooth_x
	var _smt_y = smooth_y
	
	_smt_x -= xshake
	_smt_y -= yshake 
	
	var smooth_shake_x = clamp(_smt_x, 0, smooth_x)
	var smooth_shake_y = clamp(_smt_y, 0, smooth_y)
	
	if xshakeamount != 0 && yshakeamount != 0
	{
		camera_set_view_pos(camera, smooth_shake_x, smooth_shake_y)	
	}else{
		camera_set_view_pos(camera, smooth_x, smooth_y)
	}


if instance_exists(obj_player){
	shoots = obj_player.shoots
	maxforce = obj_player.maxforce
	force = obj_player.force
}

var _esc = keyboard_check_pressed(vk_escape)
if _esc && !instance_exists(obj_transition) {
	
	global.pause = !global.pause
	
}

if !instance_exists(obj_player)
{
	global.gameover = true
}else{
	if obj_player.dead {
		global.gameover = true	
	}else{
		global.gameover = false
	}
}
layer_set_visible("gameover", global.gameover)
layer_set_visible("pause", global.pause)	
if !global.pause && !global.gameover{
	layer_set_visible("mask", false)	
}else{
	layer_set_visible("mask", true)	
}