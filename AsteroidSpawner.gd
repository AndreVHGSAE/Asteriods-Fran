extends Node2D

@export var asteroids:Array[PackedScene]
@export var powerups:Array[PackedScene]
var spawnTimer:float
var spawnCooldown:float=3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	spawnTimer-=delta
	if spawnTimer <= 0:
		spawnTimer=spawnCooldown
		spawnCooldown-=0.01
		var newAsteroid=asteroids.pick_random().instantiate() as A_Asteroid
		get_parent().add_child(newAsteroid)
		newAsteroid.global_position=global_position
		newAsteroid.On_Dmg_Tkn_Signal.connect(powerups.pick_random().instantiate)
		pass
	pass
