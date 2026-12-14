if !(instance_exists(obj_player)) and global.playerhotness = iceguy{
	if const {
		const = false		
		if hasshook = 1 {
			shake(1, 10, 0.5)
		}
	}
}

if const = false and hasshook = 1 {
	var _melt = instance_create_depth(x+sizex*20, y+sizey*20, -9999999, obj_melt)
	_melt.image_xscale = sizex
	_melt.image_yscale = sizey
	instance_destroy()
}
