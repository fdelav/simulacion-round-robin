extends Node

signal on_data_pushed(data)

var iteration = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	push_data()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

# Create data string
func _create_data_string():
	pass

func push_data():
	var data = _create_data_string()
	on_data_pushed.emit(data)
	iteration += 1
	print("data: " + data + " pushed")
