class_name List
extends Node

var items = ["Apple", "Banana", "Orange", "Grape", "Strawberry", "Pineapple", "Mango", "Watermelon", "Blueberry", "Peach"]

func create_iterator():
	return ConcreteIterator.new(items)
