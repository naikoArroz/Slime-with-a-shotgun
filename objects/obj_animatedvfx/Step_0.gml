if global.pause { 
	image_speed = 0
	exit;
}else{
	image_speed = 1	
}
if grav = true
{
	if place_meeting(x,y+3, obj_wall)
	{
		while (!place_meeting(x , y + sign(3), obj_wall)	)
		{
			y += sign(3)
		}
		
	}else{
		y += 3
	}
}