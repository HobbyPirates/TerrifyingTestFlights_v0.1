extends Node

func _ready() -> void:
	pass
	
func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("reset"):
		SaveSystem.reset_stats()
		print("Stats reset!")
