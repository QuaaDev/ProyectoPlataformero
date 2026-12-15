extends Line2D

class_name StartImpulsoAnimacion
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	animation_player.animation_finished.connect(animacion_terminada)

func animacion_terminada(_anim_name : StringName) -> void:
	self.queue_free()
