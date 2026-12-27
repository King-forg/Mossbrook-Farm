extends Node2D

@onready var smallhouse: Node2D = $"Tiny House"
@onready var bighouse: Node2D = $"Big House"

func _ready() -> void:
	var big: bool = GameState.house_config.get("big_house", false)
	$Large/CollisionPolygon2D.disabled = not big

func _process(_delta: float) -> void:
	var big: bool = GameState.house_config.get("big_house", false)
	GameState.housetype = big
	bighouse.visible = big
	$Large/CollisionPolygon2D.disabled = not big
	smallhouse.visible = not big
