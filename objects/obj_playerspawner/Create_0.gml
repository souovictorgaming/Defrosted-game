global.playerhotness = fireguy
spawnqueued = 0

customfont = font_add_sprite_ext(font, "abcdefghijklmnopqrstuvwxyz!.?-,'123456789", true, 1)

textvisible = true
alarm[1] = 120
surface_resize(application_surface, camera_get_view_width(view_camera[0]), camera_get_view_height(view_camera[0]))

levelorder = [
l0, l1, l2, l3, ending ]

levelnames = [
"1. ascent",
"2. wallkicks will work",
"3. consequences",
"4. death row",
"thanks for playing!"]

	depth = -99999999999
	
	spawny = 0
	spawnx = 0