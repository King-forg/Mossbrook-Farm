extends Node2D

@onready var nowplayerpos : Vector2

func _ready() -> void:
	if Globals.housetype:
		nowplayerpos = Vector2(44,-14)
	else:
		nowplayerpos = Vector2(260,508)
	$"Player".position = nowplayerpos
	$"Player/Camera2D".position_smoothing_enabled = false
	$Player.position = nowplayerpos
	await get_tree().physics_frame
	$"Player/Camera2D".position_smoothing_enabled = true
