class_name Collectable2D
extends Area2D

@export var identifier: String = ''

signal collected

func collect() -> void:
	collected.emit()
	
	
