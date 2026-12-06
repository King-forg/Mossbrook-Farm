extends CharacterBody2D

const START := 470.0
const WIDTH := 340.0
const SMOOTHING := 8.0

var shown := 0.0

func _process(delta: float) -> void:
	$AnimatedSprite2D.play()
	var target: float = %ProgressBar.get_as_ratio()
	shown = lerpf(shown, target, 1.0 - exp(-SMOOTHING * delta))
	position.x = START + WIDTH * shown
	
