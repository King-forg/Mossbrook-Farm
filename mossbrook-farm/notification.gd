extends Control

var queue : Array = []
var busy := false

func notify(showntext) -> void:
	if showntext in queue:
		return
	queue.append(showntext)
	if not busy:
		runqueue()
			
func runqueue() -> void:
	busy = true
	while not queue.is_empty():
		$Text.text = queue.pop_front()
		$AnimationPlayer.play("gemfound")
		await $AnimationPlayer.animation_finished
	busy = false

func suspense():
	$AnimationPlayer.play("suspense")
