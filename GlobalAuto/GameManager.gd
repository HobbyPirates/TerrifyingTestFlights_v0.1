class_name GameManagerGlobal
extends Node

const METERS_PER_SECOND: int = 8 

enum Game {
	OVER, 
	NEW, 
	PLAYING,
	#SHOPPING
}
#possible game states
enum Speed {
	RESET = 0, 
	STEP = 10, 
	START = 400,
	MAX = 2000,
}

signal game_changed(game: int)

signal paused_changed(paused: bool)

signal distance_changed(distance: int)

signal gems_changed(gems: int)


var game: int = Game.NEW: 
	set(g): 
		if g == game: 
			return
		assert(g in Game.values(), '%s is not a valid Game state.' % str(g))
		
		game = g 
		
		match game:
			Game.OVER: 
				speed = Speed.RESET
				SaveSystem.stats.gems += gems
				SaveSystem.save_stats()
			Game.NEW: 
				speed = Speed.RESET
				distance = 0 
				gems = 0 
			Game.PLAYING:
				speed = Speed.START
				SaveSystem.stats.games_count += 1
			#Game.SHOPPING:
				#SaveSystem.stats.gems = gems - isplay players total gem count for shopping
				#speed and distance can be set to 0? game shouldn't be playing/moving
			
		game_changed.emit(game)

var paused: bool = false: 
	set(p): 
		paused = p 
		paused_changed.emit(paused)
		get_tree().paused = paused
		
var speed: float = Speed.RESET:
	set(s): 
		if s > Speed.MAX: 
			return 
		speed = s 
		
var distance: float = 0.0 : 
	set(d): 
		if d < 0: 
			return
		distance = d 
		SaveSystem.stats.last_distance = floori(distance)
		distance_changed.emit(distance)
var gems: int = 0 :
	set (c): 
		if c < 0: 
			return 
		gems = c 
		gems_changed.emit(gems)
		emit_signal("property_list_changed", "gems", self.gems - 1, self.gems)
		

func _unhandled_input(event: InputEvent) -> void:
	if game == Game.NEW and event.is_action_pressed('fly'):
		game = Game.PLAYING
	if event.is_action_pressed("ui_cancel") and game == Game.PLAYING:
		paused = !paused
	get_viewport().set_input_as_handled()
	
func _process(delta: float) -> void:
	if game == Game.PLAYING:
		speed += Speed.STEP * delta 
		distance += (METERS_PER_SECOND * delta) * (speed / Speed.START)
		
