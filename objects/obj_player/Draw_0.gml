if global.pause exit;

draw_self()

//draw weapon :O
var _offset = 6//* pd
var _rot = point_direction(x,y, mouse_x, mouse_y)
var _yscale = image_xscale
draw_sprite_ext(spr_weapon, 0, x, y- _offset, 1, _yscale, _rot, c_white, 1)