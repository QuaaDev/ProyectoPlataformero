extends Node2D
class_name spawn_point

@export var ID_spawn : int##ID of spawn point
@export var ID_objetive : int##ID of the spawn point tarjet
@export var scene_objetive : String##Scene to load
@onready var area_2d: Area2D = $Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_2d.connect("body_entered",player_entered)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func player_entered(body : Node2D)-> void:
	if body.name == "Player":
		print("PIPIPI")
