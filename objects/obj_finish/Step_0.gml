if place_meeting(x,y,obj_player) && !instance_exists(obj_transition)
{
	obj_player.ts = true
	var _tr = instance_create_depth(x,y, depth-1, obj_transition)
	_tr.trm = next
}