extends Node2D

@export var asteroids:Array[PackedScene]
@export var powerups:Array[PackedScene]
var spawnTimer:float
var spawnCooldown:float=4
var spawnCount:float=0
@export_range(0, 1, 0.01) var probability:float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	spawnTimer-=delta
	if spawnTimer <= 0:
		spawnTimer=spawnCooldown
		if spawnCooldown>=0.75:
			spawnCooldown-=0.075
			pass
		var newAsteroid=asteroids.pick_random().instantiate() as A_Asteroid
		get_parent().add_child(newAsteroid)
		newAsteroid.global_position=global_position
		spawnCount+=1
		global_position=Vector2.UP.rotated(randf_range(0, 2*PI)*1000)
		if spawnCount>=10:
			var newPowerUp=powerups.pick_random().instantiate() as APowerUp
			get_parent().add_child(newPowerUp)
			newPowerUp.global_position=global_position
			spawnCount=0
			pass
		pass
	pass

func SpawnPowerUp(Asteroid) -> void:
	var NewPowerUp = powerups.pick_random().instantiate() as Node2D
	add_sibling(NewPowerUp)
	NewPowerUp.global_position=Asteroid.global_position
	print_debug("AABBBCCCC")
	pass
