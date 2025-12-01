class_name List
extends Node

var items = ["10", "21", "45", "54", "67", "99", "148", "250", "300", "798"]

func create_iterator():
	return ConcreteIterator.new(items)
