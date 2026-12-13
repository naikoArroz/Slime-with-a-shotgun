if global.pause exit;

y = wave(ystart-8, ystart+8, 4)
if instance_exists(obj_player)
{
	if place_meeting(x,y, obj_player)
	{
		obj_player.shootcount = 8
		instance_destroy(self)	
	}
}