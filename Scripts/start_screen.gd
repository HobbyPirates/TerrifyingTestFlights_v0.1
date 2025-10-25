extends Control


@onready var gems_label: Label = $MarginContainer2/HBoxContainer/gems

func _ready() -> void:
	gems_label.text = "%03d" % floori(SaveSystem.stats.gems)
	GameManager.game_changed.connect(func(game:int): 
		match game:
			GameManager.Game.NEW: 
				gems_label.text = "%d" % floori(SaveSystem.stats.gems)
				visible = true 
			GameManager.Game.PLAYING:
				visible = false
			
			
			
	)
	#I'd like to offer the player a "Shop' button somehow from the start screen, where they can
	#see and spend their gems from previos games if they want, or just view the shop items
