if place_meeting(x, y, obj_player) {
	if hasshook = false {
		hasshook = true
		vshake = true
		shake(2, 2, 0.2)
	}
}




if (vshake = true)
{ 
   shake_time -= 1; 
   var _xval = choose(-shake_magnitude, shake_magnitude); 
   var _yval = choose(-shake_magnitude, shake_magnitude); 
   shakex = xv + _xval
   shakey = yv + _yval

   if (shake_time <= 0) and fade = 0
   { 
      shake_magnitude -= shake_fade; 
	  if const {
	  shake_magnitude = clamp(shake_magnitude, .6, 99999)
	  }
      if (shake_magnitude <= 0) 
      { 
         shakex = xv
		 shakey = yv
         vshake = false; 
      } 
   } 
}

		