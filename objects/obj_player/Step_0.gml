
if state = states.run {
	pushoff = 0
	maxhsp = (keyboard_check(vk_right) - keyboard_check(vk_left))*1.2
	hsp = lerp(hsp, maxhsp, spd)
	spd = Approach(spd, .8, .015)
	
	//jump gravity
	if vsp > -.3 and vsp < 0 {
		grv = .07
	} else if vsp > .3 {
		grv = .12
	}
	else {
		grv = .1
	}
	vsp+=grv


	if place_meeting(x, y+1, obj_wall) and vsp >0 {
		if onground = 0 {
			spd = 1
			onground = 1
			coyote = buffermax
		}
	} else {
		onground = 0
		coyote = Approach(coyote, 0, 1)
	}
	
	if keyboard_check_pressed(vk_up) {
		jbuffer = buffermax
	}
	
	if coyote > 0 and jbuffer > 0 {
		audio_sound_pitch(snd_land, .8)
		audio_play_sound(snd_land, 2, false)
		audio_play_sound(snd_jump, 1, false)
		findwall(0, sign(vsp))
		vsp = jump
		jbuffer = 0
		//jumptimer = 10
		onground = 0
	}
	
	jbuffer = Approach(jbuffer, 0, 1)
	
	//var jump height vvvvv
	
	//if jumptimer > 0 and vsp < 0 {
	//	//vsp = jump
	//	if !(keyboard_check(vk_up)) {
	//		vsp /= 3
	//		jumptimer = 0
	//	}
	//	jumptimer --
	//} else {
	//	jumptimer = 0
	//}
	
	//x collisions
	var _subpixel = .5
	if place_meeting(x+hsp, y, obj_wall) {
		
		if !place_meeting(x+hsp, y-abs(hsp)-1, obj_wall) {
			hsp *= .9
			while place_meeting(x+hsp, y, obj_wall) y -= _subpixel 
		} else {
			
			while !(place_meeting(x+(sign(hsp)*_subpixel), y, obj_wall)) {
				x+=_subpixel*sign(hsp)
			}
			findwall(_subpixel*sign(hsp),0)
			if onground = 0 {
				vsp /=1.4
				//setsprite(player_walljump)
				state = states.walljump
				exit
			} else {
				hsp =0
			}
			
		}
	}
	
	
	if vsp >= 0 and !place_meeting(x+hsp, y+1, obj_wall) and place_meeting(x+hsp, y+abs(hsp)+1, obj_wall) {
		while !place_meeting(x+hsp, y+_subpixel, obj_wall) y += _subpixel
	}
	
	x += hsp

	//y collisions
	if place_meeting(x, y+vsp, obj_wall) {
		while !(place_meeting(x, y+(sign(vsp)*_subpixel), obj_wall)) {
			y+=_subpixel*sign(vsp)
		}
		findwall(0, _subpixel*sign(vsp))
			vsp = 0
	}
	y += vsp
	
	//if onground = 0 {
	//if vsp < -.3 {
	//	setsprite(player_jump)
	//} else {
	//	setsprite(player_fall)
	//}
	//}

	if hsp != 0 {
		lr = sign(hsp)	
	}
} 
else if state = states.walljump {
	//walljumping
	if sign(maxhsp) < 1.2 {
		maxhsp = sign(hsp)*1.2
	}
	
	if !keyboard_check(vk_up) {
		jumptimer = 0
	}
	//if sprite_index = player_wallcling {
	//if vsp < -.4{
	//	image_index = 0
	//} else if vsp > .1 {
	//	image_index = 2
	//} else {
	//	image_index = 1
	//}
	//}

	
	//if jumptimer = 0 {
	//	grv = .1
	//} else {
	//	grv = .03
	//}

	grv = .05
	vsp += grv
	
	vsp = clamp(vsp, -999, 2)
		
	var _subpixel = .5
	if place_meeting(x, y+vsp, obj_wall) {
		while !(place_meeting(x, y+(sign(vsp)*_subpixel), obj_wall)) {
			y+=_subpixel*sign(vsp)
		}
		findwall(0, _subpixel*sign(vsp))
		if vsp > 0 {
			state = states.run
			exit
		}
		vsp = 0
	}
	y += vsp
	
	if !place_meeting(x+sign(hsp), y, obj_wall) {
		state= states.run
		hsp = 0
		exit
	} else {
		findwall(sign(hsp), 0)
	}
	
	if keyboard_check_pressed(vk_up) {
		jbuffer = 5
	}
	
	if jbuffer > 0 {
		audio_sound_pitch(snd_land, .6)
		audio_play_sound(snd_land, 2, false)
		jbuffer = 0
		spd = 0
		jumptimer = 10
		maxhsp *= -1
		hsp = maxhsp*1.7
		vsp = jump*1.2
		state = states.run
		exit
	}
	
	jbuffer = Approach(jbuffer , 0, 1)
}
else if state = states.intro {
	if vsp > -.3 and vsp < 0 {
		grv = .07
	} else if vsp > .3 {
		grv = .12
	}
	else {
		grv = .1
	}
	vsp+=grv
	
	var _subpixel = .5
	if place_meeting(x, y+vsp, obj_wall) and !place_meeting(x, y+vsp, obj_ice) and vsp > 0 {
		while !(place_meeting(x, y+(sign(vsp)*_subpixel), obj_wall)) {
			y+=_subpixel*sign(vsp)
		}
		vsp = 0
		state = states.run
	}
	y += vsp
}

squoosh = Approach(squoosh, 0, .05)
