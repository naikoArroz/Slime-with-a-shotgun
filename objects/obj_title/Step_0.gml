y = wave(y-0.1, y+0.1, 4)

if place_meeting(mouse_x, mouse_y, self) && hovering() && mouse_check_button_pressed(mb_left){
	image_index = 1
	timer = 120
	
}
if timer > 0
{
	image_index = 1
	timer--	
}else{
	image_index = 0
	timer = 0	
}