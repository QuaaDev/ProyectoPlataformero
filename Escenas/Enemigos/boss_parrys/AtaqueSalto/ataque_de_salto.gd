extends Node2D
signal termino_habilidad
@export var numero_activaciones : int
var _activaciones_actuales : int = 0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var hurt_box: Hurt_Box = $Hurt_Box

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.animation_finished.connect(animacion_terminada)

func animacion_terminada() -> void:
	self.visible = false
	hurt_box.monitoring = false
	#await get_tree().process_frame
	if _activaciones_actuales < numero_activaciones:
		_activaciones_actuales += 1
		animated_sprite_2d.rotate(120.0)
		animated_sprite_2d.play("default")
		self.visible = true
		hurt_box.monitoring = true
	else:
		termino_habilidad.emit()
		self.queue_free()
