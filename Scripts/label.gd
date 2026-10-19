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
	var button_r1     = Input.is_joy_button_pressed(DEVICE_ID, JOY_BUTTON_RIGHT_SHOULDER)
	var button_r2     = Input.get_joy_axis(DEVICE_ID, JOY_AXIS_TRIGGER_RIGHT)
	left_stick_x = deadzone(left_stick_x)
	left_stick_y = deadzone(left_stick_y)
	right_stick_x = deadzone(right_stick_x)
	right_stick_y = deadzone(right_stick_y)
	text = "Dpad: " + str(dpad_left) + ", " + str(dpad_right) + ", " + str(dpad_up) + ", " + str(dpad_down) + "\n" + \
		"Buttons: " + str(button_square) + ", " + str(button_triangle) + ", " + str(button_circle) + ", " + str(button_cross) + "\n" + \
		"Select/Start: " + str(button_select) + ", " + str(button_start) + "\n" + \
		"Left Stick: (" + str(left_stick_x) + ", " + str(left_stick_y) + "), Right Stick: (" + str(right_stick_x) + ", " + str(right_stick_y) + ")\n" + \
		"L1/L2: " + str(button_l1) + ", " + str(button_l2) + ", R1/R2: " + str(button_r1) + ", " + str(button_r2)

func deadzone(joystick: float, threshold: float = 0.1) -> float:
	if abs(joystick) < threshold:
		return 0.0
	return joystick
