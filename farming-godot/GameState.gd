extends Node

# IF YOU ARE EDITING ANY OF THESE SETTINGS YOU ARE CHEATING!!!!!!!!!!!!!!!!!!!
# However you are playing the game and you can play however you want to. Don't be limited by me lol.

var staffactive := false
var health := 10
var oxygen := 10
var player_position := Vector2.ZERO
var has_saved_position := false
var camera_position := Vector2.ZERO
var direction := Vector2.ZERO
var itemsanim := false
var inputtype : bool = false 
var housetype : bool = false # Has big house?
var inwater := false
var under := false
var itemid : String

signal itemanimsignal(direction ,itemid)
