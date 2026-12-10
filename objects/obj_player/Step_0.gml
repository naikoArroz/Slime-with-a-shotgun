var _right = keyboard_check(vk_right) or keyboard_check(ord("D"))
var _left = keyboard_check(vk_left) or keyboard_check(ord("A"))


force = inforce  + (inforce * (shootcount * 0.33))
if mouse_check_button_pressed(mb_left)
{
	shootcount++
	var _dir = point_direction(x,y, mouse_x, mouse_y)
	
	impy -= lengthdir_y(force, _dir)
	impx -= lengthdir_x(force, _dir)
}

xspd = ((_right - _left) * spd) + impx
yspd = impy + grav

x += xspd 
y += yspd

impx = lerp(impx, 0, 0.15)
impy = lerp(impy, 0, 0.15)