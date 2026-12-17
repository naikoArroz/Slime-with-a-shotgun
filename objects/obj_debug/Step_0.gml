var _trigger = keyboard_check_pressed(vk_f3)

if _trigger {

    active = !active

}
if instance_exists(obj_player)
{
    player_alive = true 
    xspd = obj_player.xspd
    yspd = obj_player.yspd
    force = obj_player.force 
    px = obj_player.x 
    py = obj_player.y
    selected_bullet = obj_player.selectedbullet.name

}else{

    player_alive = false
    px = "?"
    py = "?"
    force = "?"
    xspd = 0
    yspd = 0
    selected_bullet = "none"

}
projectiles_existing = instance_number(obj_bullet)