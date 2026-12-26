extends Node


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("move_ur"):
		Input.action_press("move_up")
		Input.action_press("move_right")
	if Input.is_action_just_pressed("move_ul"):
		Input.action_press("move_up")
		Input.action_press("move_left")
	if Input.is_action_just_pressed("move_br"):
		Input.action_press("move_down")
		Input.action_press("move_right")
	if Input.is_action_just_pressed("move_bl"):
		Input.action_press("move_down")
		Input.action_press("move_left")
	if Input.is_action_just_released("move_ur"):
		Input.action_release("move_up")
		Input.action_release("move_right")
	if Input.is_action_just_released("move_ul"):
		Input.action_release("move_up")
		Input.action_release("move_left")
	if Input.is_action_just_released("move_br"):
		Input.action_release("move_down")
		Input.action_release("move_right")
	if Input.is_action_just_released("move_bl"):
		Input.action_release("move_down")
		Input.action_release("move_left")
	
