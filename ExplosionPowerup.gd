extends APowerUp


# Called when the node enters the scene tree for the first time.
func init() -> void:
	
	pass

func activate() -> void:
	var asteroidsToDmg: Array[A_Asteroid]
	for child in get_parent().get_children():
		if child is A_Asteroid:
			asteroidsToDmg.append(child)
			pass
		pass
	for asteroid in asteroidsToDmg:
		asteroid.take_dmg()
		pass
	pass
