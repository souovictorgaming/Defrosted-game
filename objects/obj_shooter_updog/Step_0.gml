if !place_meeting(x, y, obj_ice) {
	if cooldown <= 0 {
		var _bullet = instance_create_depth(x, y, depth+1, obj_bullet) 
		_bullet.dir = 0
		_bullet.diry = -image_yscale
		cooldown = 60
	}
	cooldown --
}