if !instance_exists(obj_player) {
	if spawnqueued = 0 {
	spawnqueued = 1
	if global.playerhotness = fireguy {
		
		alarm[0] = 20
	} else {
		audio_play_sound(snd_meltjingle, 3, false)
		alarm[0] = 60
	}
	}
}

if global.playerhotness = fireguy {
	spawnx = obj_pipe_fire.x+10
	spawny = obj_pipe_fire.y+20
} else {
	spawnx = obj_pipe_ice.x+10
	spawny = obj_pipe_ice.y+20
}