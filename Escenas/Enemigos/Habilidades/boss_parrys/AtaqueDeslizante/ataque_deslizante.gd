extends Node2D
@export var origen_habilidad : float
@export var destino_habilidad : float
@export var factor_lerp : float = .5##Define si tiende hacia un punto o hacia otro
#un lerp de .25 tiende hacia origen_habilidad, un lerp de .75 tiende hacia destino_habilidad, uno de .5 esta en el medio
@onready var hurt_box: Hurt_Box = $Hurt_Box
@onready var collision: CollisionShape2D = $Hurt_Box/CollisionShape2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var distancia_origen_destino : float = origen_habilidad - destino_habilidad
	hurt_box.position.x = lerp(origen_habilidad, destino_habilidad, factor_lerp)
	collision.shape.size = Vector2(abs(distancia_origen_destino),200)
