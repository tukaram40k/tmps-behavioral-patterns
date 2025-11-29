extends Control

var items := [10, 20, 30, 40, 50]
var index := 0

func _ready() -> void:
	update_display()

func update_display() -> void:
	$MarginContainer/HBoxContainer/DisplayLabel.text = str(items[index])

func _on_next_item() -> void:
	index = (index + 1) % items.size()
	update_display()

func _on_prev_item() -> void:
	index = (index - 1 + items.size()) % items.size()
	update_display()

func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu/menu.tscn")
