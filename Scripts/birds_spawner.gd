class_name BirdsSpawner
extends Spawner


func spawn(spawn_point: Vector2) -> void:
	var screen_width = get_viewport_rect().size.x
	var spawn_x = screen_width + 100
	spawn_point = Vector2(spawn_x, target_node.position.y) if target_node != null else spawn_point
	super.spawn(spawn_point)
