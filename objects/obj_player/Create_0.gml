
isfire = true

vsp = -2.5
maxhsp = 0
hsp = 0
grv = .2
onground = 0
turnval = 0
spd = 0

enum states {
	run,
	walljump,
	intro,
	die
}

state = states.intro

jump = -1.7
lr = 1

jumptimer = 0

pushoff = 0

//draw event vars
offx = 0
offy = 0
offxshow = 0
offyshow = 0
offeyesx = 0
offeyesy = 0
lilflameoff = 2
offoffx = 0
offoffy = 0

squoosh = .1

parttimer = 0

jbuffer = 0

coyote = 0

buffermax = 7