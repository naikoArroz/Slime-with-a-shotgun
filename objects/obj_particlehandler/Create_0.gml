ps = part_system_create()
part_system_depth(ps, -4999)

pDeath = createparticle(c_white, c_white, 120, 120, spr_part_playerdam, 1, 215, 325)
eDeath = part_emitter_create(ps)

pHit = createparticle(c_white, c_white, 75, 75, spr_part_hit, 1)
eHit = part_emitter_create(ps)

pSmoke = createparticle(c_gray, c_gray, 180, 180, spr_part_smoke, 1, 135, 45)
eSmoke = part_emitter_create(ps)

pCol = createparticle(c_white, c_white, 60, 60, spr_part_collect, 1)
eCol = part_emitter_create(ps)