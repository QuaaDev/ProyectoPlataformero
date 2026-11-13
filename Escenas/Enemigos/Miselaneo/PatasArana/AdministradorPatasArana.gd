extends Node2D
@onready var line_2d: SpiderLeg = $Line2D

func _physics_process(delta: float) -> void:
	line_2d.set_target_global(get_global_mouse_position())
