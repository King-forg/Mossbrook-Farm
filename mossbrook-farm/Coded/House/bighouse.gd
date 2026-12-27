extends Button

# hi there mods. i created a basic on off switch to hide the stuff on the right of the page then claude designed the part where it hides all the things in the world as well.
# just wanted to be transparent :D - kingforg (btw im pretty sure the claude stuff didnt count as time lol)

@onready var smallhouse : Node2D = owner.get_node("Centre/Center2/Center3/Left/Panel/SubViewportContainer/SubViewport/World2/Sprites (Y-Sorted)/Player House/Tiny House")
@onready var bighouse : TileMapLayer = owner.get_node("Centre/Center2/Center3/Left/Panel/SubViewportContainer/SubViewport/World2/Sprites (Y-Sorted)/Player House/Big House")
var on := false

func _ready() -> void:
	on = GameState.house_config.get("big_house", false)
	update_switch()

func _on_pressed() -> void:
	on = !on
	update_switch()
	GameState.house_config["big_house"] = on
	save_house_options()

func update_switch() -> void:
	if on:
		self.icon = preload("res://Coded/Switchstates/On.tres")
		$Off.modulate.a = 0.0
		$On.modulate.a = 1.0
		owner.get_node("Centre/Center2/Center3/Right/MarginContainer").hide()
	else:
		self.icon = preload("res://Coded/Switchstates/Off.tres")
		$Off.modulate.a = 1.0
		$On.modulate.a = 0.0
		owner.get_node("Centre/Center2/Center3/Right/MarginContainer").show()
	bighouse.visible = bool(on)
	smallhouse.visible = bool(!on)
	print("on=", on, " big=", bighouse.is_visible_in_tree(), " small=", smallhouse.is_visible_in_tree())

func save_house_options() -> void:
	for option_path: String in owner.OPTION_GROUPS:
		var option_button := owner.get_node_or_null(option_path) as OptionButton
		if option_button != null and option_button.selected >= 0:
			GameState.house_config[owner.OPTION_GROUPS[option_path]] = option_button.selected
	GameState.save_house_config()
