class_name SaveSystemGlobal
extends Node

const SAVE_FOLDER_PATH: String = 'user://save/'

const SAVE_FILE_NAME: String = 'stats_data.tres'

const SETTINGS_FILE_PATH: String = 'user://SETTINGS.cfg'

const SETTINGS_DEFAULT: Dictionary = {
	'audio' : {
		'master' = true,
		'music' = true,
		'sfx' = true
	}
}

var settings: Dictionary = {}
var stats: StatsData = StatsData.new()

func _ready() -> void:
	if !DirAccess.dir_exists_absolute(SAVE_FOLDER_PATH):
		DirAccess.make_dir_absolute(SAVE_FOLDER_PATH)
		
	load_stats()
	load_settings()
	 
	stats.game_booted_count += 1 
	save_stats()
	
func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_WM_GO_BACK_REQUEST:
		save_stats()
		get_tree().quit()
		
func save_stats():
	ResourceSaver.save(stats, SAVE_FOLDER_PATH + SAVE_FILE_NAME)
	
func save_settings():
	var config = ConfigFile.new()
	
	for config_section in settings:
		for config_section_key in settings[config_section]: 
			config.set_value(config_section, config_section_key, settings[config_section][config_section_key])
			
		config.save(SETTINGS_FILE_PATH)
		
func load_stats():
	if ResourceLoader.exists(SAVE_FOLDER_PATH + SAVE_FILE_NAME):
		stats = ResourceLoader.load(SAVE_FOLDER_PATH + SAVE_FILE_NAME).duplicate(true)
		

func load_settings():
	var config = ConfigFile.new()
	var error = config.load(SETTINGS_FILE_PATH)
	
	if error != OK:
		settings = SETTINGS_DEFAULT.duplicate(true)
		save_settings()
		return
	
	for config_section in config.get_sections():
		settings[config_section] = {}
		for config_section_key in config.get_section_keys(config_section): 
			settings[config_section][config_section_key] = config.get_value(config_section, config_section_key)
	if !settings.has("audio"):
		settings["audio"] = SETTINGS_DEFAULT["audio"].duplicate(true)
		save_settings()
	elif !settings["audio"].has("music") or !settings["audio"].has("sfx"):
		settings["audio"].merge(SETTINGS_DEFAULT["audio"].duplicate(true), false)
		save_settings()
	
	
func add_to_leaderboard()->void: 
	if !stats.leaderboard.is_highscore(stats.last_distance):
		return
	
	var new_entry: LeaderboardEntry = LeaderboardEntry.new(stats.name, stats.last_distance)
	stats.leaderboard.add_new_entry(new_entry)
	save_stats()
	
func reset_stats() -> void:
	var file_path: String = SAVE_FOLDER_PATH + SAVE_FILE_NAME
	if FileAccess.file_exists(file_path):
		DirAccess.remove_absolute(file_path)
		printerr("Save file deleted:" + file_path)
	else:
		printerr("Save file does not exist:" +file_path)
	stats = StatsData.new()
	save_stats()
	load_stats()
