extends OptionButton

func _on_item_selected(index:int) -> void:
	GameState.house_config["Walls"] = index
	GameState.house_config["wall"] = index + 1
	GameState.save_house_config()
