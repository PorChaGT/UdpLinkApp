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
	# Update the label text with the gamepad state
	text = "D-Pad: Left: %s, Right: %s, Up: %s, Down: %s\n" % [dpad_left, dpad_right, dpad_up, dpad_down]
	text += "Buttons: Square: %s, Triangle: %s, Circle: %s, Cross: %s, Select: %s, Start: %s\n" % [button_square, button_triangle, button_circle, button_cross, button_select, button_start]
	text += "Left Stick: X: %.2f, Y: %.2f\n" % [left_stick_x, left_stick_y]
	text += "Right Stick: X: %.2f, Y: %.2f\n" % [right_stick_x, right_stick_y]
	text += "Shoulder Buttons: L1: %s, L2: %.2f, L3: %s, R1: %s, R2: %.2f, R3: %s\n" % [button_l1, button_l2, button_l3, button_r1, button_r2, button_r3]


func deadzone(joystick: float, threshold: float = 0.05) -> float:
	if abs(joystick) < threshold:
		return 0.0
	return joystick
func max_out(joystick: float, threshold: float = 0.97) -> float:
	if abs(joystick) > threshold:
		return 1
	return joystick
