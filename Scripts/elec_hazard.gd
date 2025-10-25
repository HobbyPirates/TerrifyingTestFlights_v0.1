class_name ElecHazard
extends Node2D

#region Variables Signals
@onready var sprite_2d_rot: Sprite2D = $Sprite2DRot
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var collision_shape_2d: CollisionShape2D = $Destructor2D/CollisionShape2D

@onready var spawnable: Spawnable = $Spawnable 
@onready var visible_on_screen_notifier_2d: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D

var init_rotation: float = 0 
var is_rotating: bool = false 
var speed: int = 0 
var scrolling:bool = true : 
	set(s): 
		if s == scrolling: return
		scrolling = s

var can_rotate_within_boundary_min: int = 325 
var can_rotate_within_boundary_max: int = 735

signal screen_entered
#endregion

func _ready() -> void:
	GameManager.game_changed.connect(func(game: int): 
		match game: 
			GameManager.Game.OVER: 
				scrolling = false 
			GameManager.Game.NEW:
				scrolling = false 
				spawnable.despawn.call_deferred()
			GameManager.Game.PLAYING:
				scrolling = true
	)
	visible_on_screen_notifier_2d.screen_entered.connect(func(): self.screen_entered.emit())
	visible_on_screen_notifier_2d.screen_exited.connect(func(): spawnable.despawn.call_deferred())
	
	spawnable.root_node = self 
	spawnable.spawned.connect(func(_spawn_point: Vector2, _target_node: Node2D):
		var is_within_rotatable_boundary: bool = position.y >= can_rotate_within_boundary_min and position.y <= can_rotate_within_boundary_max
		is_rotating = is_within_rotatable_boundary and randi_range(0, 2) == 0
		rotation_degrees = 90 if !is_within_rotatable_boundary else 0
		update_sprite_visibility()
	)

func _process(delta: float) -> void:
	if scrolling:
		position.x += (-GameManager.speed - speed) * delta
	if is_rotating:
		rotation -= 1 * 1.5 * delta
		update_sprite_visibility()

func update_sprite_visibility():
	if is_rotating:
		sprite_2d.visible = false
		sprite_2d_rot.visible = true
	else:
		sprite_2d.visible = true
		sprite_2d_rot.visible = false
	if rotation_degrees == 90:
		rotation = 0.0
		sprite_2d.visible = false
		sprite_2d_rot.visible = true
	if sprite_2d_rot.visible and !is_rotating: 
		collision_shape_2d.rotation_degrees = 90.0
