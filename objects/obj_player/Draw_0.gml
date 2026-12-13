if global.pause exit;

draw_self()

var _offset = 6
var _rot = point_direction(x,y, mouse_x, mouse_y)
var _yscale = image_xscale
draw_sprite_ext(spr_weapon, 0, x, y- _offset, 1, _yscale, _rot, c_white, 1)