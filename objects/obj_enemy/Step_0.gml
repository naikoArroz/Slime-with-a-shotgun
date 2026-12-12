//MAKE DA ENEMYY!
//this game needs to have ATLEAST 11 screens (cranked to 11 ref lol)
var _pm = instance_place(x,y, obj_bullet)
if _pm
{
	instance_destroy(_pm)
	

	burst(x,y, 8, obj_particlehandler.pHit, obj_particlehandler.pHit, obj_particlehandler.eHit)
	life--	
}
var _front
if (side == 1) {
	_front = bbox_right + xspd + 8	
} else {
	_front = bbox_left + xspd - 8	
}
if instance_exists(obj_player){
	if point_distance(x,y, obj_player.x, obj_player.y )  <= 6{
			xspd = 0
			side = 1
		}
	if point_distance(x,y, obj_player.x, obj_player.y) < maxsight
	{
		var _p = point_direction(x,y, obj_player.x, obj_player.y)
		if _p > 90 && _p < 270{
			side = -1
		}else{
			side = 1	
		}
		chase = true	
	}else{
		chase = false	
	}
}else{
	chase = false	
}
	
if chase = true
{
	normaltimer = 0
	walktimer = 0
	state = "chase"	
}

switch(state)
{
	case "normal":
		//idle
		normaltimer++
		//sprite_index = spr_enemy_idle
		if normaltimer > maxnormal
		{
			maxwalk = irandom_range(60, 300)
			state = "walk"
			normaltimer = 0	
		}
	break;
	
	case "walk":

		xspd = spd * side
		if place_meeting(_front, y + 10, obj_wall) && !place_meeting(x + xspd, y, obj_wall)
		{
			x += xspd
		}
		

			
		walktimer++
	
		if walktimer >= maxwalk
		{
			maxnormal = irandom_range(60, 150)
			walktimer = 0
			state = "normal"	
		}
	
	break;
	
	case "chase": 
	
		xspd = spd * side
		
			if place_meeting(x,y, obj_player)
			{
				obj_player.dead = true	
			}
		
		maxsight = 256
	
		if place_meeting(_front, y+10, obj_wall) && !place_meeting(x+xspd, y, obj_wall)
		{
			x+= xspd 
		}
		if !chase {
			maxsight = 128
			state = "normal"	
		}

	break;
}

if life <= 0
{
	xspd = 0
	//createanimatedvfx(blabla) i need to make the sprites before i do this
	instance_destroy(id)
}
show_debug_message(life)
image_xscale = side