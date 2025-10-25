class_name Birds
extends Node2D

@onready var spawnable: Spawnable = $Spawnable
@onready var visible_on_screen_notifier_2d: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D
@onready var warning_sprite: AnimatedSprite2D = $warning_sprite
@onready var warning_timer: Timer = $warning_timer
@onready var bird_audio_player: AudioStreamPlayer2D = $BirdAudioPlayer

var aiming: bool = true
var speed: int = 375

var scrolling: bool = false : 
	set(s):
		if s == scrolling: return
		scrolling = s
var target: Node2D = null

var warning_timer_low: float = 2.0

signal screen_entered 

var bird_sounds: Array[String] = [
	"res://Audio/birdsound1.mp3",
	"res://Audio/birdsound2.mp3",
	"res://Audio/birdsound3.mp3"
]

func _ready() -> void:
	GameManager.game_changed.connect(func(game:int):
		match game: 
			GameManager.Game.OVER:
				aiming = false
				scrolling = false 
			GameManager.Game.NEW: 
				aiming = false
				scrolling = false
				spawnable.despawn.call_deferred()
	)
	visible_on_screen_notifier_2d.screen_entered.connect(func(): self.screen_entered.emit())
	visible_on_screen_notifier_2d.screen_exited.connect(func(): spawnable.despawn.call_deferred())
	
	spawnable.root_node = self
	spawnable.spawned.connect(on_spawned)
	spawnable.despawned.connect(on_despawned)
	
func _process(delta: float) -> void:
	if scrolling:
		position.x += (-GameManager.speed - speed) * delta
	if aiming and target != null:
		position.y = lerpf(position.y, target.position.y, 0.1)
	
func on_spawned(_spawn_point: Vector2, target_node: Node2D) -> void:
	target = target_node
	warning_timer.start(warning_timer_low)
	await warning_timer.timeout
	
	if GameManager.game == GameManager.Game.OVER:
		return
	warning_sprite.animation = 'warning_high'
	
	if GameManager.game == GameManager.Game.OVER:
		return
	
	warning_sprite.visible = false 
	aiming = false 
	scrolling = true 
	
	play_random_bird_sound()
	
	
func on_despawned(_new_position: Vector2) -> void:
	aiming = true 
	scrolling = false 
	warning_sprite.animation = 'warning_low'
	warning_sprite.visible = true

func play_random_bird_sound() -> void:
	if bird_sounds.size() > 0:
		var random_index: int = randi() % bird_sounds.size()
		var selected_sound_path: String = bird_sounds[random_index]
		var audio_stream: AudioStream = load(selected_sound_path)
		if audio_stream:
			bird_audio_player.stream = audio_stream
			bird_audio_player.play()
