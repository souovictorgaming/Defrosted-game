xv = x
yv = y

shakey = y
shakex = x

vshake = true

hasshook = 0

drawx = x
drawy = y

fade = 0

const = false

shake(1, 10, 0.5)

sizex = image_xscale

timer = random_range(5, 15)

audio_sound_pitch(snd_tag, 10/timer)
audio_play_sound(snd_tag, 1, false)
