extends Node

signal selected
signal deselected
signal variable_added(new_variable)
signal distances_added(new_distances)


@export var id: int
@export var pc_king: Node

var variables = []
var distances = []

var iteration = 0
var iteration_limit = 2

var is_selected = false

# Called when the node enters the scene tree for the first time.
func _ready():
	pc_king.data_pushed.connect(_on_data_pushed)
	_check_id()

# Check if the id is selected
func _check_id():
	if id == iteration:
		is_selected = true
		selected.emit()
	elif is_selected:
		is_selected = false
		deselected.emit()

# Add one number to the iterator and return
# to 0 if exceed the iterator limit
func _iterate():
	if iteration == iteration_limit:
		iteration = 0
	else: 
		iteration += 1
	_check_id()

func _add_distances(data):
	var new_distances = []
	for v in variables:
		distances.push_front([v, data])
		new_distances.push_front([v, data])
	distances_added.emit(new_distances)

func _add_variable(variable):
	variables.push_front(variable)
	variable_added.emit(variable)

func _on_data_pushed(data):
	_add_distances(data)
	if is_selected:
		_add_variable(data)
	_iterate()
