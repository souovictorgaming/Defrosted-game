if hasshook = 1 {
	var _melt = instance_create_depth(x+sizex*20, y+sizey*20, -9999999, obj_melt)
	_melt.image_xscale = sizex
	_melt.image_yscale = sizey
	instance_destroy()
}