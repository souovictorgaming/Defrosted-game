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

drawx = lerp(drawx, shakex, .7)
drawy = lerp(drawy, shakey, .7)

fade = Approach(fade, 0, .2)

