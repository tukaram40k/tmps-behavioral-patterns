## Behavioral Design Patterns

***

### Course: TMPS

### Author: Rudenco Ivan

***

### Objectives:

To implement in a project 3 behavioral design patterns.

### Used Behavioral Patterns

- Iterator - provides a way to access the elements of an aggregate objectsequentially without exposing its underlying representation.

- Observer - defines a one-to-many dependency between objects so that when one object changes state, all its dependents are notified and updated automatically.

- State - allows an object to alter its behavior when its internal state changes. The object will appear to change its class.

### Implementation

I implemented **Iterator**, **Observer**, and **State** patterns as levels in a simple game made with Godot.

#### Iterator

I used iterator pattern to create a device that cycles through a list of items. It doesn't expose the list object to the client, but allows to iterate through it instead.

Class `ConcreteIterator` provides methods to access next and previous element in a list:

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

Client can then use the iterator to access the list in a controled way:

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

**Results:**

The iterator allows to go through numbers using provided buttons:

![alt text](img/image.png)

#### Observer

I used the observer pattern to create a score keeping overla in a game of life. Whenever a cycle passes, it notifies every observer:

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

Whenever an update is sent, overlay elements are updated. It makes it so that they don't have to busywait, and are updated only when necessary:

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

**Results:**

The observer overlay shows current cycle, living cells, and total created cells:

![alt text](img/image-1.png)

#### State

I used state pattern to control behavior and animations of a player character. The character has 3 states: idle, running, and attacking. Each state is defined as a separate class:

```gd
class_name Idle
extends Node

func play(sprite: AnimatedSprite2D):
	sprite.play("idle")

```

Each state follows the same interface, so `Player` class can switch the active state at runtime:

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

This allows the `Player` class to only consern itself with switching between states, and the state specific actions will be performed by their own classes.

**Results:**

- Character in `Idle` state:

![alt text](img/image-2.png)

- Character in `Running` state:

![alt text](img/image-3.png)

- Character in `Attacking` state:

![alt text](img/image-4.png)

### Summary

In this laboratory work I implemented behavioral design patterns in a simple game. Using these patterns makes working with existing code much less messy. It also helps a lot when you need to expand the system or add new functionality, because these patterns are designed to be scalable and help with managing complex systems.