class_name Destructor2D
extends Area2D

@export_range(1, 10) var destruct_amount: int = 1

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _ready() -> void:
	area_entered.connect(func(area: Area2D):
		if area is Destructable2D:
			area.destruct(destruct_amount)
	)
	
