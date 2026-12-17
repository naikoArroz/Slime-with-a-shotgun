function hovering() {
	var _sw = sprite_width / 2
	var _sh = sprite_height / 2
	if point_in_rectangle(mouse_x, mouse_y, x - _sw, y - _sh, x + _sw, y + _sh)
	{
		return true	
	}
}

function createparticle(arg1, arg2, arg3, arg4, arg5, _scl, _dmi = 0, _dma = 359, fall = false, _min =255, _max=315, _incr=0.5, _gravel=0.01, _grang=270) {
	
	var particle = part_type_create()
	var color1 = arg1
	var color2 = arg2
	var pr1 = arg3
	var pr2 = arg4 
	
	part_type_sprite(particle, arg5, false, true, false)
	part_type_scale(particle, _scl, _scl)
	part_type_size(particle, 1, 1.25, -0.02, 0.1)
	part_type_color2(particle, color1, color2)
	part_type_alpha2(particle, 1, 0.8)
	part_type_speed(particle, 1, 2, -0.1, 0)
	part_type_direction(particle, _dmi, _dma, 0, 0)
	part_type_life(particle, pr1, pr2)
	if fall {
		part_type_orientation(particle, _min, _max, _incr, 1, true)
		part_type_gravity(particle, _gravel, _grang)	
	}
	
	return particle
}

function burst(arg1, arg2, arg3=10, arg4, arg5, arg6, _b1count = irandom_range(5,10), _b2count = irandom_range(2,5) ) {
		
	var myX = arg1 //x
	var myY = arg2 //y
	var regionSize = arg3 //size
	var part1 = arg4 //first particle
	var part2 = arg5 //second particle (can repeat if i dont have a second one)
	var emm1 = arg6 //emmiter
	
	with (obj_particlehandler) {
		part_emitter_region(ps, emm1, myX-regionSize, myX+regionSize, myY-regionSize, myY+regionSize, ps_shape_ellipse, ps_distr_gaussian)	
		part_emitter_burst(ps, emm1, part1, _b1count)
		part_emitter_burst(ps, emm1, part2, _b2count)
	
	}
	
}

function createanimatedvfx(_spr, _x,_y, _xscl=1, _yscl=1, _ang=0, _alph=1, _depth=depth-1, _grav = false)
{
	var _vfx = instance_create_depth(_x, _y, _depth, obj_animatedvfx)
	_vfx.image_xscale = _xscl
	_vfx.image_yscale = _yscl
	_vfx.image_angle = _ang 
	_vfx.sprite_index = _spr 
	_vfx.image_alpha = _alph
	_vfx.grav = _grav
}

function screenshake(_amt)
{
	with obj_camera {
		xshakeamount = _amt
		yshakeamount = _amt
	}	
}

function give_achievement(numberach){

	global.achievements[numberach] = true

}