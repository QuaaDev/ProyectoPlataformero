extends Node2D
signal eliminando_habilidad
@export var origen_habilidad : float
@export var destino_habilidad : float
@export var factor_lerp : float = .5##Define si tiende hacia un punto o hacia otro
@export var temporizador_activacion : float##Define cuanto demora en activarse la habilidad
var _contador_temporizador_activacion : float
#un lerp de .25 tiende hacia origen_habilidad, un lerp de .75 tiende hacia destino_habilidad, uno de .5 esta en el medio
@onready var hurt_box: Hurt_Box = $Hurt_Box
@onready var collision: CollisionShape2D = $Hurt_Box/CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	hurt_box.monitoring = false
	var distancia_origen_destino : float = origen_habilidad - destino_habilidad
	hurt_box.position.x = lerp(origen_habilidad, destino_habilidad, factor_lerp)
	collision.shape.size = Vector2(abs(distancia_origen_destino),200)
#128
	sprite_2d.position.x = lerp(origen_habilidad, destino_habilidad, factor_lerp)
	sprite_2d.scale.x = abs(distancia_origen_destino)/128

func _process(delta: float) -> void:
	_contador_temporizador_activacion += delta
	if _contador_temporizador_activacion > temporizador_activacion:
		hurt_box.monitoring = true
		sprite_2d.scale.y += 7 * delta
	if sprite_2d.scale.y > 2:
		eliminando_habilidad.emit()
		self.queue_free()
	
