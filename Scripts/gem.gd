class_name Gem
extends Node2D

@onready var visible_on_screen_notifier_2d: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D
@onready var spawnable: Spawnable = $Spawnable
@onready var collectable_2d: Area2D = $Collectable2D

var speed: int = 0
var scrolling:bool = true : 
	set(s):
		if s == scrolling: return
		scrolling = s

signal screen_entered

func _ready() -> void:
	GameManager.game_changed.connect(func(game:int):
		match game:
			GameManager.Game.OVER:
				scrolling = false
			GameManager.Game.NEW:
				scrolling = false 
			GameManager.Game.PLAYING:
				scrolling = true
	)
	collectable_2d.collected.connect(collected)
	visible_on_screen_notifier_2d.screen_entered.connect(func(): self.screen_entered.emit())
	visible_on_screen_notifier_2d.screen_exited.connect(func(): spawnable.despawn.call_deferred())
	
	spawnable.root_node = self 
	
func _process(delta: float) -> void:
	if scrolling:
		position.x += (-GameManager.speed - speed) * delta
		
func collected() -> void:
	GameManager.gems += 1
	spawnable.despawn.call_deferred()
