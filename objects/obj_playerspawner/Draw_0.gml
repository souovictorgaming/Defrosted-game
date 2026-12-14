draw_set_font(customfont)
draw_set_halign(fa_center)
draw_set_valign(fa_center)

if textvisible = true {
	var _level = array_get_index(levelorder, room)
	var _name = array_get(levelnames, _level)
	draw_sprite(bar, 0, room_width/2, room_height/4)
	draw_text(room_width/2, room_height/4, _name)
}
