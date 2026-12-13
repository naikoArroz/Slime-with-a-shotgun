if global.pause { 
	image_speed = 0
	exit;
}else{
	image_speed = 1	
}
//MAKE DA ENEMYY!
//this game needs to have ATLEAST 11 screens (cranked to 11 ref lol)
var _pm = instance_place(x,y, obj_bullet)
if _pm
{
	instance_destroy(_pm)
	
	burst(x,y, 12, obj_particlehandler.pBul1, obj_particlehandler.pBul2, obj_particlehandler.eBul, 1, 0)
	burst(x,y, 8, obj_particlehandler.pHit, obj_particlehandler.pHit, obj_particlehandler.eHit)
	life--	
}
var _front
if instance_exists(obj_player){
	if point_distance(x,y, obj_player.x, obj_player.y) < maxsight
	{
		var _p = point_direction(x,y, obj_player.x, obj_player.y)
		if abs(obj_player.x - x) > 8 {
			if _p > 90 && _p < 270{
				side = -1
			}else{
				side = 1	
			}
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
		sprite_index = spr_enemy_idle
		if normaltimer > maxnormal
		{
			maxwalk = irandom_range(60, 300)
			state = "walk"
			normaltimer = 0	
		}
	break;
	
	case "walk":

		xspd = spd * side
		sprite_index = spr_enemy_walk
		if (side == 1) {
			_front = bbox_right + xspd + 8	
		} else {
			_front = bbox_left + xspd - 8	
		}
		if place_meeting(_front, y + 10, obj_wall) && !place_meeting(x + xspd, y, obj_wall)
		{
			x += xspd
		}else{
			
			side = -side
			x += side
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
	
	
		if instance_exists(obj_player) && abs(obj_player.x - x) > 8{
			
			sprite_index = spr_enemy_walk
			xspd = spd * side
			if (side == 1) {
				_front = bbox_right + xspd + 8	
			} else {
				_front = bbox_left + xspd - 8	
			}
		
				if place_meeting(x,y, obj_player)
				{
					obj_player.dead = true	
				}
		
			maxsight = 256
	
			if place_meeting(_front, y+10, obj_wall) && !place_meeting(x+xspd, y, obj_wall)
			{
				x+= xspd 
			}else{
				xspd = 0
				//x += side
			}
			if !chase {
				maxsight = 128
				state = "normal"	
			}
		}else{
			xspd = 0	
		}

	break;
}

if life <= 0
{
	xspd = 0
	createanimatedvfx(spr_enemy_death, x, y, 1, 1, 0, 1, depth-1, false)
	instance_destroy(id)
}
show_debug_message(life)
image_xscale = side