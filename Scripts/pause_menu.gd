class_name PauseMenu
extends Control

@export var audio_paused: AudioStream
@export var audio_select: AudioStream

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

#AUDIO LINES HAVE BEEN COMMENTED OUT
#ADD AUDIO AND REVIEW CODE

#region Variables

## The index for the sfx audio bus.
@onready var audio_bus_sfx_index: int = AudioServer.get_bus_index('Sfx')
## The index for the music audio bus.
@onready var audio_bus_music_index: int = AudioServer.get_bus_index('Music')

@onready var sfx_butt: TextureButton = $VBoxContainer/TextureRect/HBoxContainer/SFX_butt
@onready var music_butt: TextureButton = $VBoxContainer/TextureRect/HBoxContainer/Music_butt
@onready var resume_butt: Button = $VBoxContainer/VBoxContainer/resume_butt
@onready var restart_butt: Button = $VBoxContainer/VBoxContainer/restart_butt
@onready var home_butt: Button = $VBoxContainer/VBoxContainer/home_butt
#endregion

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and GameManager.game == GameManager.Game.PLAYING:
		GameManager.paused = !GameManager.paused
		get_viewport().set_input_as_handled()
		if GameManager.paused:
			return
		play_audio(audio_paused)

func _ready() -> void:
	music_butt.toggled.connect(on_music_toggled)
	sfx_butt.toggled.connect(on_sfx_toggled)
	GameManager.paused_changed.connect(on_paused_changed)
	home_butt.pressed.connect(on_home_button_pressed)
	resume_butt.pressed.connect(on_resume_button_pressed)
	restart_butt.pressed.connect(on_restart_button_pressed)
	
	music_butt.set_pressed_no_signal(!SaveSystem.settings.audio.music)
	sfx_butt.set_pressed_no_signal(!SaveSystem.settings.audio.sfx)
	
	music_butt.disabled = false
	sfx_butt.disabled = false
	
	AudioServer.set_bus_mute(audio_bus_music_index, !SaveSystem.settings.audio.music)
	AudioServer.set_bus_mute(audio_bus_sfx_index, !SaveSystem.settings.audio.sfx)
	
func on_home_button_pressed() -> void:
	GameManager.game = GameManager.Game.NEW
	GameManager.paused = false
	
func on_music_toggled(toggled_on: bool) -> void:
	play_audio(audio_select)
	AudioServer.set_bus_mute(audio_bus_music_index, toggled_on)
	SaveSystem.settings.audio.music = !toggled_on
	SaveSystem.save_settings()
	music_butt.set_pressed_no_signal(toggled_on)
	
func on_paused_changed(paused: bool) -> void:
	visible = paused
	if paused: 
		play_audio(audio_paused)
	
func on_restart_button_pressed() -> void:
	GameManager.game = GameManager.Game.NEW
	GameManager.game = GameManagerGlobal.Game.PLAYING
	GameManager.paused = false 
	play_audio(audio_select)

func on_resume_button_pressed() -> void:
	GameManager.paused = false
	play_audio(audio_select)
	
func on_sfx_toggled(toggled_on: bool) -> void:
	play_audio(audio_select)
	AudioServer.set_bus_mute(audio_bus_sfx_index, toggled_on)
	SaveSystem.settings.audio.sfx = !toggled_on
	SaveSystem.save_settings()
	sfx_butt.set_pressed_no_signal(toggled_on)

func play_audio(audio_stream: AudioStream) -> void:
	if audio_stream == null:
		return
	audio_stream_player.stream = audio_stream
	audio_stream_player.play()
	
