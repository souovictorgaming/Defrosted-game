application_surface_enable(false);
game_width = camera_get_view_width(view_camera[0]);
game_height = camera_get_view_height(view_camera[0]);
camera_set_view_size(view_camera[0], game_width + 1, game_height + 1);
display_set_gui_size(game_width, game_height);
view_surf = -1;

offset = 0
offmax = 0

offsety = 0
offmaxy = 0

push = 10

if instance_exists(obj_player) {
var _guy = obj_player

vy = floor(_guy.y - (game_height/2) + offset)
vx = floor(_guy.x - (game_width/2) + offset)

camvy = vy
camvx = vx

camdifx = 0
camdify = 0
}