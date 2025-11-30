class_name ConcreteIterator
extends Node

var items: Array
var index := -1

func _init(data: Array):
	items = data

func next():
	index += 1
	if index >= items.size():
		index = 0
	return items[index]

func prev():
	index -= 1
	if index < 0:
		index = items.size() - 1
	return items[index]
