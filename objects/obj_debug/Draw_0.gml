var _camera = obj_camera
var _camid = obj_camera.camera
var _camx = camera_get_view_x(_camid)
var _camy = camera_get_view_y(_camid)
var _camw = camera_get_view_width(_camid)
var _camh = camera_get_view_height(_camid)
var _offset = 16
var _alive = "Alive"
var _xspd = xspd
var _yspd = yspd
var _force = force
var _projs = projectiles_existing
var _px = px
var _py = py
var _selbul = selected_bullet
if !player_alive {

    _alive = "Dead"

}else{

    

}

draw_text(_camx+_offset, _camy+_offset,"Player State: " + _alive)
draw_text(_camx+_offset, _camy+(_offset*2), "Player xspd: " + _xspd)
draw_text(_camx+_offset, _camy+(_offset*3), "Player yspd: " + _yspd)
draw_text(_camx+_offset, _camy+(_offset*4), "Knockback Force: " + _force)
draw_text(_camx+_offset, _camy+(_offset*5), "Projectiles on Screen: " + _projs)
draw_text(_camx+_offset, _camy+(_offset*6), "Player X: " + _px )
draw_text(_camx+_offset, _camy+(112), "Player Y: " + _py)
draw_text(_camx+_offset, _camy+(_offset*8), "Selected Bullet: " + _selbul)
