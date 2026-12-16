extends TextureRect

var state := ["Food", "Cat", "Sleep", "Startled"]

var current : String

#func _ready() -> void:
	#wiggle()
	#
#func _process(delta: float) -> void:
	#if current == "Food":
		#$Food.show()
		#$Cat.hide()
		#$Sleep.hide()
		#$Startled.hide()
		#show()
	#elif current == "Cat":
		#$Food.hide()
		#$Cat.show()
		#$Sleep.hide()
		#$Startled.hide()
		#show()
	#elif current == "Sleep":
		#$Food.hide()
		#$Cat.hide()
		#$Sleep.show()
		#$Startled.hide()
		#show()
	#elif current == "Startled":
		#$Food.hide()
		#$Cat.hide()
		#$Sleep.hide()
		#$Startled.show()
		#show()
	#elif current == "Hide":
		#$Food.hide()
		#$Cat.hide()
		#$Sleep.hide()
		#$Startled.hide()
		#hide()

func wiggle() -> void:
	while true:
		position = Vector2(-12,-30)
		await get_tree().create_timer(0.5).timeout
		position = Vector2(-12,-29)
		await get_tree().create_timer(0.5).timeout
