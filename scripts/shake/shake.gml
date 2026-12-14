function shake(_time, _magnitude, _fade)
{
      vshake = true;
      shake_time = _time;
      shake_magnitude = _magnitude;
      shake_fade = _fade;
}

function findwall(difx, dify) {
	var _wall = instance_place(x+difx, y+dify, obj_ice) 
	if isfire = true {
	with _wall {
		if hasshook = 0 {
			audio_sound_pitch(snd_tag, random_range(.8, 1.2))
			audio_play_sound(snd_tag, 1, false)
		fade = 2
		shake(1, 5, 0.5)
		hasshook = 1
	}
	}
}
}

function checktype() {
	
	sprite_index = global.playerhotness

	if sprite_index = fireguy {
		isfire = true
	} else isfire = false

}