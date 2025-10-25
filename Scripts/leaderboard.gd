class_name Leaderboard
extends Resource

const MAX_ENTRIES: int = 10

@export var entries: Array[LeaderboardEntry] = []

func is_highscore(distance: int) -> bool:
	return should_entry_be_added(LeaderboardEntry.new('', distance))
	
	
func should_entry_be_added(entry: LeaderboardEntry) -> bool:
	if entries.size() < MAX_ENTRIES:
		return true
	return entry.is_greater_than(entries[-1])
	
func add_new_entry(new_entry: LeaderboardEntry) -> LeaderboardEntry:
	if !should_entry_be_added(new_entry):
		return null
		
	if entries.is_empty() or entries[-1].is_greater_than(new_entry):
		entries.append(new_entry)
		return new_entry
	
	for i in entries.size():
		if new_entry.is_greater_than(entries[i]):
			entries.insert(i, new_entry)
			resize_entries()
			return new_entry
	return null
	
func resize_entries():
	if entries.size() > MAX_ENTRIES:
		entries.resize(MAX_ENTRIES)
