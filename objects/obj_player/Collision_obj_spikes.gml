if state != states.die {
if isfire = 1 {
	part_create(firepart)
} else part_create(dust)
instance_destroy(obj_playerspawner)
state = states.die
alarm[0] = 30
}