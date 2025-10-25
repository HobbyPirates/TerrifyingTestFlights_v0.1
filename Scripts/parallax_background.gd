class_name GameBackground
extends ParallaxBackground


var scrolling: bool = false : 
	set(s):
		if s == scrolling: return 
		scrolling = s 
		
		
func _ready() -> void:
	GameManager.game_changed.connect(func(game:int):
		match game: 
			GameManager.Game.OVER:
				scrolling = false
			GameManager.Game.NEW: 
				scrolling = false
				scroll_base_offset = Vector2.ZERO
			GameManager.Game.PLAYING: 
				scrolling = true
		) 
	
func _process(delta: float) -> void:
	if scrolling: 
		scroll_base_offset.x += -GameManager.speed * delta 
