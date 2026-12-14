if instance_exists(obj_player) {

if image_xscale = 1 {
	if obj_player.x > vx+2 {
		x = vx
	} else {
		x = 9999999999999999999999999999
	}
} else {
	if obj_player.x < vx-2 {
		x = vx
	} else {
		x = 9999999999999999999999999999
	}
}

}