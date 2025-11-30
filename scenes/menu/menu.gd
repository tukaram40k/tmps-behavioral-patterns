extends Control

func _on_pattern_1_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/iterator-pattern/iterator.tscn")

func _on_pattern_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/observer-pattern/game-of-life.tscn")

func _on_pattern_3_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/state-pattern/game.tscn")

func _on_quit() -> void:
	get_tree().quit()
