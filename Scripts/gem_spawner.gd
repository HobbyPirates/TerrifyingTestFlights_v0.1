class_name GemSpawner
extends Spawner

var between_gems_timer: Timer = Timer.new()

var interrupt_spawning: bool = false

func _ready() -> void:
	super._ready()
	
	add_child(between_gems_timer)
	
	GameManager.game_changed.connect(func(game: int):
		match game: 
			GameManager.Game.OVER, GameManager.Game.NEW:
				interrupt_spawning = true
	)

func on_time_to_spawn() -> void:
	timer.stop()
	var spawn_point = SpawnerManager.get_available_spawn_point()
	if spawn_point is not Vector2: 
		timer.start(get_time())
		return
		
	var amount = randi_range(5, 10)
	for c in amount:
		if interrupt_spawning:
			interrupt_spawning = false
			break
		var interval_divider = GameManager.speed / GameManager.Speed.START
		between_gems_timer.start(0.3 / interval_divider)
		spawn(spawn_point)
		await between_gems_timer.timeout
		between_gems_timer.stop()
	finished_spawning.emit(spawn_point)
