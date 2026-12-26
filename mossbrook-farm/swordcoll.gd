extends Area2D

var inside := false
var triggered := false
var waiting := false

func _ready() -> void:
	%swordanim.play("sword")

func _process(delta: float) -> void:
	if waiting:
		if %swordanim.is_playing():
			return
		else:
			%Sword2.getsword()
	if inside:
		if triggered:
			return
		if Input.is_action_just_pressed("interact"):
			%swordanim.play("recieve", 3)
			waiting = true


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		inside = true


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		inside = false
