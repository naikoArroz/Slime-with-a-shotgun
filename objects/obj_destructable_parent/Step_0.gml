if place_meeting(x,y, obj_bullet)
{

    hp -= obj_bullet.damage
    //make the particle of hit

}
if hp <= 0{

    destroyself()

}

if destroy {

    dtimer++
    if dtimer = tdestroy
    {

        destroyself()

    }

}