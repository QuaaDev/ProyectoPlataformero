extends RigidBody2D
class_name proyectil_pegajoso
@onready var timer: Timer = $Timer
@onready var area_2d: Area2D = $Area2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(morir)
	area_2d.body_entered.connect(jugador_detectado)

func morir() -> void:
	queue_free()

func jugador_detectado(body : Node2D) -> void:
	if body is Player:
		print("Aplicando alteracion!")
		var alteracion := AlteracionMovimientoPlano.new()
		alteracion.valor_alteracion = Vector2(-150,0)
		alteracion.duracion_timer = 5.0
		body.carpet_alteraciones.add_child(alteracion)
		call_deferred("morir")
