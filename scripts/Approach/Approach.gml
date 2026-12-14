function Approach(spd, max_speed, acceleration)
{
    if (spd < max_speed) {
        spd += acceleration;
        if (spd > max_speed) {
            return max_speed;
        }
    } else {
        spd -= acceleration;
    
        if (spd < max_speed) {
            return max_speed;
        }
    }
    
    return spd;
}