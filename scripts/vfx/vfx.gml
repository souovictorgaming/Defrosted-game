function setsprite(sprite) {
	if sprite_index != sprite {
		image_speed = 1
		image_index=0
		sprite_index=sprite
	}
}

function part_create(sprite) {
//ParticleSystem2
var _ps = part_system_create();
part_system_draw_order(_ps, true);

//Emitter
var _ptype1 = part_type_create();
part_type_sprite(_ptype1, sprite, true, true, false)
part_type_size(_ptype1, 1, 1, 0, 0);
part_type_scale(_ptype1, 1, 1);
part_type_speed(_ptype1, 1, 2, 0, 0.1);
part_type_direction(_ptype1, 40, 148, 0, 0);
part_type_gravity(_ptype1, 0.1, 270);
part_type_orientation(_ptype1, 0, 0, 0, 0, false);
part_type_colour3(_ptype1, $FFFFFF, $FFFFFF, $FFFFFF);
part_type_alpha3(_ptype1, 1, 1, 1);
part_type_blend(_ptype1, false);
part_type_life(_ptype1, 10, 30);

var _pemit1 = part_emitter_create(_ps);
part_emitter_region(_ps, _pemit1, -2.5, 2.5, -2.5, 2.5, ps_shape_rectangle, ps_distr_linear);
part_emitter_burst(_ps, _pemit1, _ptype1, 15);

part_system_position(_ps, x, y);

}


function _360splode(sprite) {
//ParticleSystem2
var _ps = part_system_create();
part_system_draw_order(_ps, true);

//Emitter
var _ptype1 = part_type_create();
part_type_sprite(_ptype1, sprite, true, true, false)
part_type_size(_ptype1, 1, 1, 0, 0);
part_type_scale(_ptype1, 1, 1);
part_type_speed(_ptype1, .5, 1, 0, 0.1);
part_type_direction(_ptype1, 0, 360, 0, 0);
part_type_gravity(_ptype1, 0.05, 270);
part_type_orientation(_ptype1, 0, 0, 0, 0, false);
part_type_colour3(_ptype1, $FFFFFF, $FFFFFF, $FFFFFF);
part_type_alpha3(_ptype1, 1, 1, 1);
part_type_blend(_ptype1, false);
part_type_life(_ptype1, 10, 30);

var _pemit1 = part_emitter_create(_ps);
part_emitter_region(_ps, _pemit1, -2.5, 2.5, -2.5, 2.5, ps_shape_rectangle, ps_distr_linear);
part_emitter_burst(_ps, _pemit1, _ptype1, 15);

part_system_position(_ps, x, y);

}