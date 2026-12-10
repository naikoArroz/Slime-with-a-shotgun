draw_self()

//draw weapon :O
var _offsetX = 12 * pd
var _rot = point_direction(x,y, mouse_x, mouse_y)

draw_sprite_ext(spr_weapon, 0, x-_offsetX, y, image_xscale, image_yscale, _rot, c_white, 1)