var i = 0

if fade = 0 {
repeat array_length(barpos) {
	array_set(barpos, i, lerp(array_get(barpos, i), -50, array_get(barspd, i)))
	i++
}

} else if fade = 1 {
	array_set(barpos, i, lerp(array_get(barpos, i), -200, array_get(barspd, i)))
	i++
}
