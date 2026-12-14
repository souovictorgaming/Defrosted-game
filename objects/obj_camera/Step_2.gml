if instance_exists(obj_player) {
var _guy = obj_player

offset = Approach(offset, offmax, .2)
offsety = Approach(offsety, offmaxy, 1)

vx = floor(_guy.x - (game_width/2) + offset)
vy = floor(_guy.y - (game_height/2)) - offsety

camvy = vy

camvx = vx 

camera_set_view_pos(view_camera[0], clamp(camvx, 0, room_width-game_width)-1, clamp(round(camvy), 0, room_height-game_height-1));

x = camera_get_view_x(view_camera[0])
y = camera_get_view_y(view_camera[0])

if (!surface_exists(view_surf)) {
    view_surf = surface_create(game_width + 1, game_height + 1)
}
view_surface_id[0] = view_surf

var _guy = obj_player

if _guy.lr != 0 {
	push += _guy.lr
} else {
	push = 0
}

}