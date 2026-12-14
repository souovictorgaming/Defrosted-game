if fade > 0 {
draw_sprite_ext(ice, image_index+5, xv, yv, image_xscale, image_yscale, 0, image_blend, .7)
}
draw_sprite_ext(sprite_index, image_index, drawx, drawy, image_xscale, image_yscale, 0, image_blend, 1)	
draw_sprite_ext(sprite_index, image_index+5, drawx, drawy, image_xscale, image_yscale, 0, image_blend, sign(fade))	

