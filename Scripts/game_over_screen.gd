class_name GameOverScreen
extends Control

#region Variables

@export var leaderboard_entry_scene: PackedScene
@onready var continue_butt: Button = $HBoxContainer/MarginContainer/highscore/continue_butt
@onready var restart_butt: Button = $HBoxContainer/MarginContainer/leaderboard/restart_butt
@onready var home_butt: Button = $HBoxContainer/MarginContainer/leaderboard/home_butt
@onready var container_highscore: VBoxContainer = $HBoxContainer/MarginContainer/highscore
@onready var container_leaderboard: VBoxContainer = $HBoxContainer/MarginContainer/leaderboard
@onready var container_leaderboard_entries: VBoxContainer = $HBoxContainer/MarginContainer/leaderboard/TabContainer/LEADERBOARD/MarginContainer/VBoxContainer
@onready var label_gems: Label = $HBoxContainer/VBoxContainer/HBoxContainer/gems
@onready var label_distance: Label = $HBoxContainer/VBoxContainer/distance
@onready var line_edit_leaderboard_name: LineEdit = $HBoxContainer/MarginContainer/highscore/leaderboard_name

var new_highscore: bool = false : 
	set(h):
		new_highscore = h
		line_edit_leaderboard_name.text = SaveSystem.stats.name
		container_highscore.visible = new_highscore
		show_leaderboard = !new_highscore
var show_leaderboard: bool = false:
	set(l):
		show_leaderboard = l
		if show_leaderboard:
			generate_leaderboard()
		container_leaderboard.visible = show_leaderboard
		container_highscore.visible = !show_leaderboard
		
#endregion

func _ready() -> void:
	GameManager.game_changed.connect(on_game_changed)
	continue_butt.pressed.connect(on_continue)
	home_butt.pressed.connect(on_home)
	restart_butt.pressed.connect(on_restart)
	
## Generating the leaderboard from the data in the save system.
func generate_leaderboard():
	for i in SaveSystem.stats.leaderboard.entries.size():
		var entry: LeaderboardEntry = SaveSystem.stats.leaderboard.entries[i]
		var entry_ui: LeaderboardEntryUI
		if container_leaderboard_entries.get_child_count() > i and container_leaderboard_entries.get_child(i) is LeaderboardEntryUI:
			entry_ui = container_leaderboard_entries.get_child(i)
		else:
			entry_ui = leaderboard_entry_scene.instantiate()
			container_leaderboard_entries.add_child(entry_ui)
		entry_ui.order = i + 1
		entry_ui.resource = entry
		entry_ui.setup_labels()


func on_continue() -> void:
	SaveSystem.stats.name = line_edit_leaderboard_name.text if !line_edit_leaderboard_name.text.is_empty() else SaveSystem.stats.name
	SaveSystem.add_to_leaderboard()
	show_leaderboard = true
	
func on_game_changed(game: int) -> void:
	match game:
		GameManager.Game.NEW:
			visible = false 
		GameManager.Game.OVER:
			label_distance.text = "%dM" % floori(GameManager.distance)
			label_gems.text = "%d" % floori(GameManager.gems)
			new_highscore = SaveSystem.stats.leaderboard.is_highscore(int(GameManager.distance))
			visible = true

func on_home() -> void:
	GameManager.game = GameManager.Game.NEW
	
func on_restart() -> void:
	GameManager.game = GameManager.Game.NEW; GameManager.game = GameManager.Game.PLAYING

#offer player access to shop via game over screen button 'shop'
#func on_shop_pressed() -> void:
	#GameManager.game = #GameManager.Game.SHOPPING
	#need to create a shop scene? Open with options to spend gems

func play_audio(audio_stream: AudioStream) -> void: 
	if audio_stream == null:
		return
		#need to add audio stuff later
