@abstract class_name A_Asteroid extends RigidBody2D

var On_Dmg_Tkn_Signal: Signal

@export_range(0,500) var reward : int = 10

@abstract func on_Dmg_Tkn() -> void

@onready var screen_size = get_viewport_rect().size

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _ready() -> void:
	body_entered.connect(damage_ship)
	linear_velocity=Vector2.UP.rotated(randf_range(-1, 1)*2*PI)*200
	pass
	
func _process(delta: float) -> void:
	screen_wrap()
	pass

func damage_ship(other : RigidBody2D) -> void:
	if !(other is Ship): return
	(other as Ship)._take_dmg()
	pass
	
func take_dmg() -> void:
	GameManager.score += reward
	on_Dmg_Tkn()
	On_Dmg_Tkn_Signal.emit(self)
	pass
	
func _take_dmg() -> void:
	On_Dmg_Tkn_Signal.emit(self)
	on_Dmg_Tkn()
	GameManager.score += reward
	pass
	
func screen_wrap():
	if global_position.x > screen_size.x:
		global_position.x = 1
	if global_position.x < -1:
		global_position.x = screen_size.x
	if global_position.y > screen_size.y:
		global_position.y = 1
	if global_position.y < -1:
		global_position.y = screen_size.y
	pass
	
