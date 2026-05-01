extends Node

signal data_pushed(data)

var iteration = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	push_data()

# Create data string
func _create_data_string():
	return "M" + str(iteration)

func push_data():
	var data = _create_data_string()
	data_pushed.emit(data)
	iteration += 1
	#print("data: " + data + " pushed")
