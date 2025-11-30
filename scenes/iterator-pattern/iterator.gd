extends Control

var list = List.new()
var list_iterator = list.create_iterator()

@onready var display = $MarginContainer/HBoxContainer/DisplayLabel

func _ready() -> void:
	_on_next_item()

func _on_next_item() -> void:
	display.text = str(list_iterator.next())

func _on_prev_item() -> void:
	display.text = str(list_iterator.prev())

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu/menu.tscn")
