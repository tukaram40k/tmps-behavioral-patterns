## Behavioral Design Patterns

***

### Course: TMPS

### Author: Rudenco Ivan

***

### Objectives:

* Study and understand the Behavioral Design Patterns;
* Implement in a project 3 behavioral design patterns


### Added Behavioral Patterns

I implemented **Iterator**, **Observer**, and **State** patterns as part of a game made with Godot.

---

## Iterator

```gd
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

```

```gd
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

```

## Observer

```gd
class_name Observer
extends Node

@onready var cycle_label = $VBox/HBoxContainer/CycleLabel
@onready var living_label = $VBox/HBoxContainer2/LivingLabel
@onready var created_label = $VBox/HBoxContainer3/CreatedLabel

func on_stats_changed(cycle, living, total_created):
	cycle_label.text = str(cycle)
	living_label.text = str(living)
	created_label.text = str(total_created)

```

```gd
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

```

## State

```gd
func _ready():
	idle_anim = Idle.new()
	run_anim = Running.new()

func _physics_process(delta):
	var direction = Input.get_vector("run_left", "run_right", "run_up", "run_down")

	if direction == Vector2.ZERO:
		player_state = "idle"
	else:
		player_state = "running"

	velocity = direction * speed
	move_and_slide()

	if player_state == "idle":
		idle_anim.play($AnimatedSprite2D)
	else:
		run_anim.play($AnimatedSprite2D, direction)
```

```gd
class_name Idle
extends Node

func play(sprite: AnimatedSprite2D):
	sprite.play("idle")

```

### Summary

In this laboratory work I implemented behavioral design patterns in a simple game. Using these patterns makes working with existing code much less messy. It also helps a lot when you need to expand the system or add new functionality, because these patterns are designed to be scalable and help with managing complex systems.