extends Node2D

@export var cell_scene : PackedScene

var row_count : int = 45
var column_count : int = 80
var cell_width: int = 50

var cell_matrix: Array = []
var previous_cell_states: Array = []

var cycle_number: int = 0
var living_cells: int = 0
var total_created_cells: int = 0

var cycle_delay := 0.1
var cycle_timer := 0.0

var stats_subject: Node

func _ready():
	# Create stats subject
	stats_subject = load("res://scenes/observer-pattern/lib/event_publisher.gd").new()
	add_child(stats_subject)

	# Register overlay as observer
	# Adjust the path if your overlay is elsewhere
	var overlay = get_node("Observer")
	stats_subject.add_observer(overlay)

	var rng = RandomNumberGenerator.new()

	for column in range(column_count):
		cell_matrix.push_back([])
		previous_cell_states.push_back([])

		for row in range(row_count):
			var cell = cell_scene.instantiate()
			add_child(cell)

			cell.position = Vector2(column * cell_width, row * cell_width)

			var alive = !(rng.randi_range(0, 1) or is_edge(column, row))

			cell.visible = alive
			previous_cell_states[column].push_back(alive)

			cell_matrix[column].push_back(cell)

func is_edge(column, row):
	return row == 0 or column == 0 or row == row_count - 1 or column == column_count - 1

func get_count_of_alive_neighbours(column, row):
	var count = 0
	for x in range(-1, 2):
		for y in range(-1, 2):
			if not (x == 0 and y == 0):
				if previous_cell_states[column + x][row + y]:
					count += 1
	return count

func get_next_state(column, row):
	var current = previous_cell_states[column][row]
	var neighbours_alive = get_count_of_alive_neighbours(column, row)

	if current:
		if neighbours_alive > 3:
			return false
		elif neighbours_alive < 2:
			return false
	else:
		if neighbours_alive == 3:
			return true

	return current

func _process(delta):
	cycle_timer += delta
	if cycle_timer < cycle_delay:
		return
	cycle_timer = 0.0
	
	# Save previous state
	for column in range(column_count):
		for row in range(row_count):
			previous_cell_states[column][row] = cell_matrix[column][row].visible

	# Update grid + collect stats
	var created_this_cycle = 0
	living_cells = 0

	for column in range(column_count):
		for row in range(row_count):
			if !is_edge(column, row):
				var next = get_next_state(column, row)
				var current = cell_matrix[column][row].visible

				if next and !current:
					created_this_cycle += 1

				cell_matrix[column][row].visible = next

				if next:
					living_cells += 1

	total_created_cells += created_this_cycle
	cycle_number += 1

	# Notify overlay
	stats_subject.notify_stats(
		cycle_number,
		living_cells,
		total_created_cells
	)
