extends Button

@export var game: PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pressed.connect(StartGame)
	pass # Replace with function body.

func StartGame() -> void:
	get_tree().change_scene_to_packed(game)
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
