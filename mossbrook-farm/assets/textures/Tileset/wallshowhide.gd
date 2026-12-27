extends Node2D

const HOUSE_GROUPS := [
	"Walls",
	"Roof",
	"Frame",
	"Roof2",
	"WindowL",
	"WindowR",
]
const HOUSE_RANGES := {
	"Door": [0, 10],
	"Stairs": [10, 12],
}

func _ready() -> void:
	GameState.house_config_changed.connect(load_house_config)
	load_and_apply(GameState.house_config)

func load_house_config() -> void:
	if GameState.has_house_config:
		load_and_apply(GameState.house_config)

func load_and_apply(data: Dictionary) -> void:
	if data is Dictionary:
		var isbig : bool = data.get("big_house", false)
		visible = not isbig
		var big_house := get_node_or_null(".../Big House") as CanvasItem
		if big_house != null:
			big_house.visible = isbig
		var shadow := get_node_or_null("../Shadow") as CanvasItem
		if shadow != null:
			shadow.visible = true

		for group_name: String in HOUSE_GROUPS:
			var saved_index := int(data.get(group_name, 0))
			var group := get_node_or_null(group_name) as Node2D
			if group != null:
				show_variant(group, saved_index)

		var chimney := get_node_or_null("Chimney") as Node2D
		if chimney != null:
			show_chimney_sides(
				chimney,
				int(data.get("ChimneyL", 0)),
				int(data.get("ChimneyR", 0))
			)

		var door := get_node_or_null("Door") as Node2D
		if door != null:
			show_variant_range(
				door,
				int(data.get("Door", 0)),
				0,
				10
			)
			show_variant_range(
				door,
				int(data.get("Stairs", 0)),
				10,
				12
			)

		if not data.has("Walls"):
			var legacy_wall := int(data.get("wall", 1)) - 1
			var walls := get_node_or_null("Walls") as Node2D
			if walls != null:
				show_variant(walls, legacy_wall)

func show_variant(group: Node2D, index: int) -> void:
	var variant_count := group.get_child_count()
	index = clampi(index, 0, variant_count - 1)
	for variant_index in variant_count:
		var variant := group.get_child(variant_index)
		if variant is CanvasItem:
			variant.visible = variant_index == index

func show_variant_range(group: Node2D, index: int, range_start: int, range_end: int) -> void:
	index = clampi(index, 0, range_end - range_start - 1)
	for variant_index in range(range_start, range_end):
		var variant := group.get_child(variant_index)
		if variant is CanvasItem:
			variant.visible = variant_index - range_start == index

func show_chimney_sides(group: Node2D, left_index: int, right_index: int) -> void:
	left_index = clampi(left_index, 0, 2)
	right_index = clampi(right_index, 0, 2)

	var chimney_left := group.get_node_or_null("ChimneyL") as CanvasItem
	var chimney_left_2 := group.get_node_or_null("ChimneyL2") as CanvasItem
	var chimney_right := group.get_node_or_null("ChimneyR") as CanvasItem
	var chimney_right_2 := group.get_node_or_null("ChimneyR2") as CanvasItem

	if chimney_left != null:
		chimney_left.visible = false
	if chimney_left_2 != null:
		chimney_left_2.visible = false
	if chimney_right != null:
		chimney_right.visible = false
	if chimney_right_2 != null:
		chimney_right_2.visible = false

	if left_index == 1 and chimney_left != null:
		chimney_left.visible = true
	elif left_index == 2 and chimney_left_2 != null:
		chimney_left_2.visible = true

	if right_index == 1 and chimney_right != null:
		chimney_right.visible = true
	elif right_index == 2 and chimney_right_2 != null:
		chimney_right_2.visible = true
