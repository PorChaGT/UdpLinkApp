extends Label
const DEVICE_ID = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "hola"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var dpad_left = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_DPAD_LEFT)
	var dpad_right = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_DPAD_RIGHT)
	var dpad_up = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_DPAD_UP)
	var dpad_down = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_DPAD_DOWN)
	var button_square = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_X)
	var left_stick_x = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_LEFT_X)
	var left_stick_y = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_LEFT_Y)
	var right_stick_x = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_RIGHT_X)
	var right_stick_y = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_RIGHT_Y)
	if abs(left_stick_x) < 0.05:
		left_stick_x = 0
	text = str(left_stick_x)
	pass
