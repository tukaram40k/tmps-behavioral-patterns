class_name EventPublisher
extends Node

var observers: Array = []

func add_observer(observer):
	observers.append(observer)

func remove_observer(observer):
	observers.erase(observer)

func notify_stats(cycle: int, living: int, total_created: int):
	for o in observers:
		o.on_stats_changed(cycle, living, total_created)
