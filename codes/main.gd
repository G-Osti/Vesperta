extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Called whenever a registered input happens.
func _input(event: InputEvent) -> void:
	# Quits the game when a return button is pressed
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().quit()
