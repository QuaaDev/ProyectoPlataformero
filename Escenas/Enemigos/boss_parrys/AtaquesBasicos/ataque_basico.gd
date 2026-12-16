extends Node2D

@export var delay_lanzamiento : float
var contador_delay_lanzamiento : float
var orientacion_lanzamiento : bool = true##Si es true, el proyectil va a la derecha
@export var velocidad_proyectil : float
@onready var hurt_box: Hurt_Box = $Hurt_Box
@export var cuando_hacer_free : float
var contador_cuando_hacer_free : float = 0 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hurt_box.body_entered.connect(collision_con_player)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	contador_delay_lanzamiento += delta
	contador_cuando_hacer_free += delta
	if contador_delay_lanzamiento > delay_lanzamiento:
		if orientacion_lanzamiento:
			self.position.x += velocidad_proyectil*delta
		else:
			self.position.x -= velocidad_proyectil*delta
	if contador_cuando_hacer_free > cuando_hacer_free:
		self.queue_free()

func collision_con_player(body : Node2D):
	if body is Player:
		self.queue_free()
