extends Label
const DEVICE_ID = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "hola"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var left_stick_x = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_LEFT_X)
	if abs(left_stick_x) < 0.05:
		left_stick_x = 0
	text = str(left_stick_x)
	pass
