if !place_meeting(x, y, obj_shooter) and !place_meeting(x, y, obj_shooter_updog) {
	_360splode(bulletpart)
	audio_sound_pitch(snd_partdestroy, random_range(.8, 1.2))
	audio_play_sound(snd_partdestroy, 1, false)
	instance_destroy()
}