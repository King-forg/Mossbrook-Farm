extends Area2D

@export var message_label: Label
@export var touchbutton: TouchScreenButton
@export var house_scene: String = "res://Coded/House/house_thing.tscn"

var player_inside: bool = false

func _ready() -> void:
	print("MessageArea ready in scene: ", get_tree().current_scene.scene_file_path)
	message_label.visible = false
	touchbutton.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	find_message_label()

func find_message_label() -> void:
	if message_label != null:
		return

	message_label = get_tree().get_first_node_in_group("bottom_prompt") as Label

func _process(_delta: float) -> void:
	if message_label == null:
		find_message_label()

	if Input.is_action_just_pressed("interact"):
		print("E pressed | player_inside: ", player_inside)

	if player_inside and Input.is_action_just_pressed("interact"):
		enter_house()

func enter_house() -> void:
	print("enter_house called")
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player != null:
		GameState.player_position = player.global_position
		GameState.has_saved_position = true
		var camera := get_viewport().get_camera_2d()
		if camera != null:
			GameState.camera_position = camera.global_position

	print("exists: ", ResourceLoader.exists(house_scene), " | path: ", house_scene)
	if not ResourceLoader.exists(house_scene):
		push_error("House scene not found: " + house_scene)
		return

	loadscene(house_scene)

const loadingscreenpath := preload("res://Coded/tscn_scenes/LoadingScreen.tscn")

func loadscene(target: String) -> void:
	if target.is_empty():
		return
	var loadingscreen := loadingscreenpath.instantiate()
	loadingscreen.nextscene = target
	get_tree().root.add_child(loadingscreen)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_inside = true
		if message_label != null:
			message_label.visible = true
		if touchbutton != null:
			touchbutton.show()

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_inside = false
		if message_label != null:
			message_label.visible = false
		if touchbutton != null:
			touchbutton.hide()
