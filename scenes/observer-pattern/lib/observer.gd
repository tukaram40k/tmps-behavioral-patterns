class_name Observer
extends Node

@onready var cycle_label = $VBox/HBoxContainer/CycleLabel
@onready var living_label = $VBox/HBoxContainer2/LivingLabel
@onready var created_label = $VBox/HBoxContainer3/CreatedLabel

func on_stats_changed(cycle, living, total_created):
	cycle_label.text = str(cycle)
	living_label.text = str(living)
	created_label.text = str(total_created)
