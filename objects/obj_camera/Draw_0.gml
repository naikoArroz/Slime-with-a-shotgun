draw_self()
var _offsetx = 36
var _offsety = 36
var _camw = camera_get_view_width(camera)
var _camh = camera_get_view_height(camera)
var _camx = camera_get_view_x(camera)
var _camy = camera_get_view_y(camera) + (_camh - _offsety)
var _frm = shoots * 2

draw_sprite(spr_gui_shoots, _frm, _camx+_offsetx, _camy)
