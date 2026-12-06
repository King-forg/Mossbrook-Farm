extends Area2D

@export var interact: TouchScreenButton
@export var inhouse: String = "res://in_playerhouse.tscn"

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

var running := false

func enter_house() -> void:
	if running:
		return
	GameState.player_position = %"Player".position
	GameState.has_saved_position = true
	GameState.camera_position = %"Player/Camera2D".position
	running = true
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
	var vel2 := 1.00
	%Player.can_move = false
	%Dooropen.show()
	var animright : Vector2
	for i in range(50):
		var oldpos : Vector2 = %Player.position
		if %Player.position.x > -214:
			%Player.position.x -= 0.1 * vel2
			animright = %Player.position - oldpos
		elif %Player.position.x < -218:
			%Player.position.x += 0.1 * vel2
			animright = %Player.position - oldpos
		else:
			animright = %Player.position - oldpos
		%"Player/PlayerAnimation".update_animation(animright, false, false)
		%Player.position.y -= 0.125 * vel2
		vel2 += 0.03
		await get_tree().create_timer(0.01).timeout
		loadscene(inhouse)

const loadingscreenpath := preload("res://Coded/tscn_scenes/LoadingScreen.tscn")

func loadscene(target: String) -> void:
	if target.is_empty():
		return
	var loadingscreen := loadingscreenpath.instantiate()
	loadingscreen.nextscene = target
	get_tree().root.add_child(loadingscreen)
	%Player.can_move = true
	running = false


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
