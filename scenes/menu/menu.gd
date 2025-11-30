extends Control

func _on_pattern_1_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/iterator/iterator.tscn")

func _on_pattern_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/observer/game.tscn")

func _on_pattern_3_pressed() -> void:
	pass # Replace with function body.

func _on_quit() -> void:
	get_tree().quit()
