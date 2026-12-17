if global.pause { 
	image_speed = 0
	exit;
}else{
	image_speed = 1	
}
var _right = keyboard_check(vk_right) or keyboard_check(ord("D"))
var _left = keyboard_check(vk_left) or keyboard_check(ord("A"))

var _dir = point_direction(x,y, mouse_x, mouse_y)

if _dir > 90 && _dir < 270{
	pd = -1
}else{
	pd = 1	
}
image_xscale = pd

if place_meeting(x, y+1, obj_wallslowing)
{

	spd = 2

}else{

	spd = 4

}
force = (inforce  + (inforce * (shootcount * 0.125))) * selectedbullet.knockback

if force > maxforce {
	force = maxforce	
}
var _ph = obj_particlehandler
var _offset = lengthdir_x(24, _dir)
var _offsety = lengthdir_y(12, _dir) - 8
if mouse_check_button_pressed(mb_left) && shoots < maxshoots && shoots != 1.5
{
	global.stats.shoots_fired += 1
	screenshake(3)
	burst(x+_offset,y+_offsety, 12, _ph.pSmoke, _ph.pSmoke, _ph.eSmoke, 2, 1)
	shoots++
	shootcount++
	var _shot = instance_create_depth(x+_offset,y+_offsety, depth, obj_bullet)
	_shot.dir = _dir
	_shot.spd = 4 + ( 2 * (shootcount * 0.1))
	impy -= lengthdir_y(force, _dir)
	impx -= lengthdir_x(force, _dir)
}
if mouse_check_button_pressed(mb_right) && shoots < maxshoots
{
	global.stats.shoots_fired += 1
	burst(x+_offset,y+_offsety, 12, _ph.pSmoke, _ph.pSmoke, _ph.eSmoke, 1, 0)
	shoots += 0.5
	shootcount++
	var _shot = instance_create_depth(x+_offset,y+_offsety,depth,obj_bullet)
	_shot.dir = _dir
	_shot.spd = 4 + ( shootcount * 0.1)
	impy -= lengthdir_y(force/2, _dir)
	impx -= lengthdir_x(force/2, _dir)
}
if instance_exists(obj_shootcountdivide)
{
	if place_meeting(x,y, obj_shootcountdivide)
	{
		shootcount = 12
	}
}


xspd = ((_right - _left) * spd) + ( impx / 1.5 )
yspd = (impy/1.2) + grav
if ts {
	xspd = 0
}
if place_meeting(x + xspd, y, obj_wall)
{
	while (!place_meeting(x + sign(xspd), y, obj_wall)	)
	{
		x += sign(xspd)	
	}
	xspd = 0
	impx = 0
}
x += xspd 

if place_meeting(x, y + yspd, obj_wall)
{
	while (!place_meeting(x, y + sign(yspd), obj_wall)	)
	{
		y += sign(yspd)
	}
	if (yspd > 0) {
		onair = false
		shoots = 0
	}	
	yspd = 0
	impy = 0
}else{
	onair = true	
}

y += yspd
if onair {
	if yspd > 0
	{
	sprite_index = spr_player_fall	
	if image_index = 2{
		image_speed = 0	
	}
	}
}
if sprite_index != spr_player_fall {
	image_speed = 1	
}
if xspd != 0 && !onair{
	sprite_index = spr_player_walk
}
if xspd = 0 && yspd = 0
{
	sprite_index = spr_player_idle 	
}
if instance_exists(obj_kilwall)
{
	if place_meeting(x,y, obj_kilwall){
		dead = true
	} 
}
if dead {
	global.stats.deaths += 1
	createanimatedvfx(spr_player_death,x,y, 1, 1, 0, 1, depth-1, true)
	screenshake(6)
	burst(x,y,8,  obj_particlehandler.pDeath,  obj_particlehandler.pDeath, obj_particlehandler.eDeath)
	instance_destroy(self)	
}

impx = lerp(impx, 0, 0.15)
impy = lerp(impy, 0, 0.15)