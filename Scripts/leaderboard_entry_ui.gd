class_name LeaderboardEntryUI
extends Control


@onready var order_lab: Label = $order_lab
@onready var distance_lab: Label = $distance_lab
@onready var name_lab: Label = $name_lab
@onready var date_lab: Label = $date_lab

var order: int = 1 
var resource: LeaderboardEntry = LeaderboardEntry.new()

func setup_labels() -> void:
	order_lab.text = '%s.' % str(order)
	distance_lab.text = '%dM' % floori(resource.distance)
	name_lab.text = '%s' %resource.name
	date_lab.text = '%s' %resource.date.replace('-','.')
	
