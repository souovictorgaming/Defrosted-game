
//var _cam = obj_camera

//draw_text(x,y,hsp)

//var _dx = _cam.vx+_cam.game_width/2
//var _dy = _cam.vy+_cam.game_height/2
//draw_sprite_ext(sprite_index, image_index, _cam.vx+_cam.game_width/2, (_cam.vy+_cam.game_height/2), lr, image_yscale, image_angle, image_blend, image_alpha);
if state != states.die {
//flame mid
draw_sprite_ext(sprite_index, 1, x+offxshow+floor(offoffx)-lr, y+offyshow+offoffy/2, 1, 1, 0, image_blend, 1)
//flame point
draw_sprite_ext(sprite_index, 2, x+(offxshow*lilflameoff)+floor((offoffx*1.5))-lr, y+(offyshow*lilflameoff)+offoffy, lr, 1, 0, image_blend, 1)
//flame body
if state = states.walljump {
	draw_sprite_ext(sprite_index, 4, x, y, lr, 1, 0, image_blend, 1)
} else draw_sprite_ext(sprite_index, 0, x, y, lr, 1, 0, image_blend, 1)
//flame face
draw_sprite_ext(sprite_index, 3, x+offeyesx, y+offeyesy, lr, 1, 0, image_blend, 1)	
}