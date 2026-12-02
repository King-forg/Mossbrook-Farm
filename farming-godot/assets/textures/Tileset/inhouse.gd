extends Area2D

@export var interact: TouchScreenButton
@export var inhouse: String = "res://Coded/House/house_thing.tscn"

var player_inside: bool = false

func _ready() -> void:
	%Dooropen.hide()
	if interact != null:
		interact.hide()
		print("Interact node: ", interact.get_path())
		print("Visible: ", interact.visible)
		print("Visible in tree: ", interact.is_visible_in_tree())
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(_delta: float) -> void:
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

	print("exists: ", ResourceLoader.exists(inhouse), " | path: ", inhouse)
	if not ResourceLoader.exists(inhouse):
		push_error("House scene not found: " + inhouse)
		return

	%Dooropen.show()
	await get_tree().create_timer(1).timeout

	var result := get_tree().change_scene_to_file(inhouse)
	print("change_scene result: ", result, " (0 = OK)")


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_inside = true
		if interact != null:
			interact.show()


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_inside = false
		if interact != null:
			interact.hide()
			print("Hiding interact from: ", get_path())
