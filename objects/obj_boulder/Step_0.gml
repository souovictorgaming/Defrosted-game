if position_meeting(obj_player.x+16, obj_player.y, self) and obj_player.state = s.swing and obj_player.drop = 0 {
	if !(fall = 1) {
	   shake = true;
      shake_time = 12;
      shake_magnitude = 2;
      shake_fade = 1;
	  fall = 1
	  alpha = 1.2
	  obj_player.drop = 1
	  falldelay = maxdelay
}
	
}

if fall = 1 {
	depth = -50
	if falldelay < 0 {
		y+= vsp * obj_player.slowmo
		vsp += grv
		vsp = clamp(vsp, 0, maxvsp)
	} else {
		falldelay --
	}
}

alpha = Approach(alpha, 0, .05)

if (shake) 
{ 
   shake_time -= 1; 
   var _xval = choose(-shake_magnitude, shake_magnitude); 
   var _yval = choose(-shake_magnitude, shake_magnitude); 
   x = xv + _xval
   y = yv + _yval

   if (shake_time <= 0) 
   { 
      shake_magnitude -= shake_fade; 

      if (shake_magnitude <= 0) 
      { 
         x = xv
		 y = yv
         shake = false; 
      } 
   } 
}