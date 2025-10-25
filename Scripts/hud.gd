class_name HUD
extends Control

@onready var distance_label: Label = $HBoxContainer/VBoxContainer/MarginContainer/distance
@onready var pause_button: TextureButton = $HBoxContainer/VBoxContainer3/MarginContainer/PauseButton
@onready var gems_label: Label = $HBoxContainer/VBoxContainer/MarginContainer2/HBoxContainer/gems

func _ready() -> void:
	GameManager.game_changed.connect(func(game: int):
		match game:
			GameManager.Game.OVER, GameManager.Game.NEW:
				visible = false
			GameManager.Game.PLAYING:
				visible = true
	)
	GameManager.distance_changed.connect(func(distance: float):distance_label.text = "%03dM" %floori(distance))
	GameManager.gems_changed.connect(func(gems: float): gems_label.text = "%03d" %floori(gems))
	pause_button.pressed.connect(func(): GameManager.paused = true)
 
