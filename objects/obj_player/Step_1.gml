//if isfire = true and !place_meeting(x, y, obj_pipe) {
//	if parttimer <= 0 {
//		parttimer = 30
//		part_create()
//	}
//	parttimer --
//}	
//winning!

if y < 0 {
	if isfire = true {
		instance_destroy()
	} else {
		instance_create_layer(0, 0, "UI", obj_mario)
		instance_destroy(obj_playerspawner)
		instance_destroy()
	}
	
}