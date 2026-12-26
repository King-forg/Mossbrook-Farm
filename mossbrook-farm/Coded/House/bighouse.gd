extends Button

# hi there mods. i created a basic on off switch to hide the stuff on the right of the page then claude designed the part where it hides all the things in the world as well.
# just wanted to be transparent :D - kingforg (btw im pretty sure the claude stuff didnt count as time lol)

var on := false

func _ready() -> void:
	self_modulate.a = 0.0

func _on_pressed() -> void:
	on = not on
	if on:
		self_modulate.a = 1.0
		%Off.modulate.a = 0.0
		save_house_options()
	else:
		self_modulate.a = 0.0
		%Off.modulate.a = 1.0
	%MainThing.visible = not on
	%OtherThing.visible = on

func save_house_options() -> void:
	for option_path: String in owner.OPTION_GROUPS:
		var option_button := owner.get_node_or_null(option_path) as OptionButton
		if option_button != null and option_button.selected >= 0:
			GameState.house_config[owner.OPTION_GROUPS[option_path]] = option_button.selected
	GameState.save_house_config()
