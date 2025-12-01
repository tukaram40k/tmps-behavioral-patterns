extends Control

var list = List.new()
var list_iterator = list.create_iterator()

@onready var display = $DisplayLabel

func _ready() -> void:
	_on_next_item()

func _on_next_item() -> void:
	display.text = str(list_iterator.next())

func _on_prev_item() -> void:
	display.text = str(list_iterator.prev())
