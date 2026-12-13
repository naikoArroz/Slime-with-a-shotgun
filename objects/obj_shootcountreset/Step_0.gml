if global.pause exit;

y = wave(ystart-8, ystart+8, 4)
if instance_exists(obj_player)
{
	if place_meeting(x,y, obj_player)
	{
		var _ph = obj_particlehandler
		burst(x,y, 12, _ph.pCol, _ph.pCol, _ph.eCol)
		obj_player.shootcount = 0
		instance_destroy(self)	
	}
}