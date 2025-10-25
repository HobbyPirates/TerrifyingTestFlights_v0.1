class_name LeaderboardEntry
extends Resource

@export var name: String = 'Player Name'
@export var distance: int = 0
@export var date: String = Time.get_date_string_from_system()

func _init(n: String = 'Player Name', d: int = 0):
	name = n
	distance = d
	date = Time.get_date_string_from_system()
	
func is_greater_than(entry: LeaderboardEntry) -> bool:
	return self.distance > entry.distance
