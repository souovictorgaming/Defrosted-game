var _offxspd = .1
var _offyspd = .1

if state = states.run or state = states.intro{
	if isfire = true {
		//fire animations
		if onground = 1 {
			offx = -hsp*4
			if sign(maxhsp) = 0 {
				offy = -2
				lilflameoff = 2
			} else {
				offy = -1
				lilflameoff = 2 	}
		} else {
			_offxspd = .5
			_offyspd = .5
			offx = -hsp*1
			offy = -vsp*3
			lilflameoff = 2
		}
	} else {
		//ice animations
		if onground = 1 {
		_offxspd = .5
		_offyspd = .5
			offx = -lr*4
			offy = 0
			}
		 else {
			_offxspd = .5
			_offyspd = .5
			offx = -hsp
			offy = -vsp*2
			lilflameoff = 1
		}
	}
} else {
	if isfire = true {
		lilflameoff = 2
	} else lilflameoff = 1
	_offyspd = 2
	_offxspd = 2
	offx = lr*2
	offy = -vsp*3
}

offxshow = Approach(offxshow, offx, _offxspd)
offyshow = Approach(offyshow, offy, _offyspd)


offxshow = clamp(offxshow, -1.5, 1.5)
if isfire = true {
	offyshow = clamp(offyshow, -2.5, 4)
} else {
	offyshow = clamp(offyshow, -4, 4)
}
var _vsp = sign(vsp)

offeyesx = Approach(offeyesx, lr, .1)
offeyesy = Approach(offeyesy, _vsp, .1)

if isfire = true {
	
if onground = 1 {
	if sign(maxhsp) = 0 {
		if lr = 1 {
			offoffx = sine_between(current_time / 1000, .4, 0, 2) - 1;
		} else {
			offoffx = sine_between(current_time / 1000, .4, -1, 1);
		}
		offoffy = sine_between(current_time / 1000, .8, 0, -2)+1;
	} else {
		offoffx = 0
		offoffy = sine_between(current_time / 1000, .8, -1, 1);
	}
	
} else{
			if lr = 1 {
			offoffx = sine_between(current_time / 1000, .8, 0, 2) - 1;
		} else {
			offoffx = sine_between(current_time / 1000, .8, -1, 1);
		}
		offoffy = 0
}
}

