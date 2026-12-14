
	image_index = 0
	image_yscale = lerp(image_yscale, 0, .04)
	if image_yscale < .3 {
		timer --
		if timer < 0 {
			image_xscale = lerp(image_xscale,0, .2)
			if image_xscale < .2 {
				instance_destroy()
			}
		}
	}
	else {
			image_xscale = lerp(image_xscale, sizex*1.5, .03)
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

drawx = lerp(drawx, shakex, .7)
drawy = lerp(drawy, shakey, .7)