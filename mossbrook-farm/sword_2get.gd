extends TileMapLayer

var tween : Tween
var taken := false


func getsword() -> void:
	var target = %Player.position
	taken = true
	tween = create_tween()
	tween.tween_property(self , "position",target, 3)
	
func _process(delta: float) -> void:
	if taken == false or not visible:
		return
	var posp10x = %Player.position.x + 10
	var posn10x = %Player.position.x - 10
	var posp10y = %Player.position.y + 10
	var posn10y = %Player.position.y - 10
	if position.x > posn10x and position.x < posp10x:
		if position.y > posn10y and position.y < posp10y:
			var added = Hotbars.additem("res://Coded/Items/Data/iron/gold_sword.tres",preload("res://Coded/Items/Data/iron/gold_sword.tres"))
			print("added " + str(added) + " bars " + str(Hotbars.bars))
			if added:
				hide()
				taken = true
			else:
				pass
