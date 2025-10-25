class_name Destructable2D
extends Area2D

@onready var damage_sound: AudioStreamPlayer2D = $DamageSound

@export_range(1, 10) var health: int = 1:
	set(h):
		health = h if h >= 0 else 0
		if health == 0:
			destroyed.emit()

signal destroyed 

func destruct(amount: int = health) -> void:
	health -= amount
	damage_sound.play()
