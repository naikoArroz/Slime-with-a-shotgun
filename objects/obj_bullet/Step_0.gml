if global.pause exit;

x += lengthdir_x(spd, dir )
y += lengthdir_y(spd, dir )

var _ph = obj_particlehandler
if place_meeting(x,y, obj_wall)
{
	burst(x,y, 12, _ph.pBul1, _ph.pBul2, _ph.eBul, irandom_range(2,3), irandom_range(1,2))
	instance_destroy(id)	
}

image_angle = dir