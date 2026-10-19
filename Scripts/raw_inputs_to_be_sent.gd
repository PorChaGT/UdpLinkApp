extends Label
const DEVICE_ID = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "hola"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# Get the state of the gamepad buttons and axes
	var dpad_left = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_DPAD_LEFT)
	var dpad_right = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_DPAD_RIGHT)
	var dpad_up = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_DPAD_UP)
	var dpad_down = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_DPAD_DOWN)
	var button_square = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_X)
	var button_triangle = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_Y)
	var button_circle = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_B)
	var button_cross = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_A)
	var button_select = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_BACK)
	var button_start = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_START)
	var left_stick_x = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_LEFT_X)
	var left_stick_y = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_LEFT_Y)
	var right_stick_x = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_RIGHT_X)
	var right_stick_y = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_RIGHT_Y)
	var button_l1     = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_LEFT_SHOULDER)
	var button_l2     = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_TRIGGER_LEFT)
	var button_l3	 = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_LEFT_STICK)
	var button_r1     = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_RIGHT_SHOULDER)
	var button_r2     = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_TRIGGER_RIGHT)
	var button_r3	 = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_RIGHT_STICK)
	# Deadzone the joysticks to avoid ghost movements
	left_stick_x = deadzone(left_stick_x)
	left_stick_y = deadzone(left_stick_y)
	right_stick_x = deadzone(right_stick_x)
	right_stick_y = deadzone(right_stick_y)
	# Max out the triggers to avoid ghost movements
	left_stick_x = max_out(left_stick_x)
	left_stick_y = max_out(left_stick_y)
	right_stick_x = max_out(right_stick_x)
	right_stick_y = max_out(right_stick_y)
	dpad_left = numerize_bools(dpad_left)
	dpad_right = numerize_bools(dpad_right)
	dpad_up = numerize_bools(dpad_up)
	dpad_down = numerize_bools(dpad_down)
	button_square = numerize_bools(button_square)
	button_triangle = numerize_bools(button_triangle)
	button_circle = numerize_bools(button_circle)
	button_cross = numerize_bools(button_cross)
	button_select = numerize_bools(button_select)
	button_start = numerize_bools(button_start)
	button_l1 = numerize_bools(button_l1)
	button_l3 = numerize_bools(button_l3)
	button_r1 = numerize_bools(button_r1)
	button_r3 = numerize_bools(button_r3)
	left_stick_x = float_to_arduino(left_stick_x)
	left_stick_y = float_to_arduino(left_stick_y)
	right_stick_x = float_to_arduino(right_stick_x)
	right_stick_y = float_to_arduino(right_stick_y)
	button_l2 = float_to_arduino(button_l2)
	button_r2 = float_to_arduino(button_r2)
	# Update the label text with the gamepad state
	text = "These are the values that will be sent to the Microcontroller:\n"
	text += str(dpad_left) + "," + str(dpad_right) + "," + str(dpad_up) + "," + str(dpad_down) + "," + str(button_square) + "," + str(button_triangle) + "," + str(button_circle) + "," + str(button_cross) + "," + str(button_select) + "," + str(button_start) + "," + str(left_stick_x) + "," + str(left_stick_y) + "," + str(right_stick_x) + "," + str(right_stick_y) + "," + str(button_l1) + "," + str(button_l2) + "," + str(button_l3) + "," + str(button_r1) + "," + str(button_r2) + "," + str(button_r3)


func deadzone(joystick: float, threshold: float = 0.05) -> float:
	if abs(joystick) < threshold:
		return 0.0
	return joystick
func max_out(joystick: float, threshold: float = 0.97) -> float:
	if abs(joystick) > threshold:
		if joystick > 0:
			return 1.0
		else:
			return -1.0
	return joystick
func numerize_bools(bool_value: bool) -> int:
	if bool_value:
		return 1
	else:
		return 0
func float_to_arduino(double_value: float) -> int:
	return int(double_value * 100) + 100
