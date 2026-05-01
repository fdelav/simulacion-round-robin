extends Node2D

@export var pc_minion: Node

var variable_rectangle
var distance_rectangle
var distance_spawn_position
var variable_spawn_position
var offset = 25

func _ready():
	# load instantiable scenes
	variable_rectangle = preload("res://Scenes/variable.tscn")
	distance_rectangle = preload("res://Scenes/distance.tscn")
	# set spawn position to 0
	distance_spawn_position = Vector2.ZERO
	variable_spawn_position = Vector2.ZERO
	# connect signals
	pc_minion.variable_added.connect(_on_pc_minion_variable_added)
	pc_minion.distances_added.connect(_on_pc_minion_distances_added)

func _add_variable_rectangle():
	var instance =variable_rectangle.instantiate()
	$VariableSpawner.add_child(instance)
	instance.position = variable_spawn_position
	variable_spawn_position.y -= offset

func _add_distance_rectangle():
	var instance = distance_rectangle.instantiate()
	$DistanceSpawner.add_child(instance)
	instance.position = distance_spawn_position
	distance_spawn_position.y -= offset

func _on_pc_minion_variable_added(variable):
	_add_variable_rectangle()

func _on_pc_minion_distances_added(distances):
	for d in distances:
		_add_distance_rectangle()
