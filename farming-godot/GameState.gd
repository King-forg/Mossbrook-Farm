extends Node

var player_position := Vector2.ZERO
var has_saved_position := false
var camera_position := Vector2.ZERO
var direction := Vector2.ZERO
var itemsanim := false
var inputtype : bool = false 


signal itemanimsignal(direction ,itemid)
