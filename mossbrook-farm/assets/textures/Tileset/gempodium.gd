extends Node2D

var oldtotal: int = -1

func _ready() -> void:
	update_display()

func display(podiumnum: int) -> void:
	var stage := clampi(podiumnum, 0, 5)
	for podium_stage in range(1, 6):
		var podium_layer := get_node("Podium%d" % podium_stage) as CanvasItem
		podium_layer.visible = podium_stage == stage

func _process(_delta: float) -> void:
	update_display()

func update_display() -> void:
	var total := Gemglobal.findtotal()
	if total == oldtotal:
		return

	display(total)
	oldtotal = total
