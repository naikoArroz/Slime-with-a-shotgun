draw_self()
var _offsetx = 24
var _offsety = 24
var _camw = camera_get_view_width(camera)
var _camh = camera_get_view_height(camera)
var _camx = camera_get_view_x(camera)
var _camy = camera_get_view_y(camera) + (_camh - _offsety)
draw_sprite(spr_player_walk, 0, _camx+_offsetx, _camy)