extends RigidBody2D
class_name proyectil_pegajoso_class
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
		var alteracion := AlteracionMovimientoPlano.new()#Crea la alteracion a aplicar
		alteracion.valor_alteracion = Vector2(-250,0)#Inyecta los valores
		alteracion.duracion_timer = 3.0
		body.carpet_alteraciones.add_child(alteracion)#Y lo guarda en la carpeta de valores
		call_deferred("morir")
