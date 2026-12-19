extends StateBaseEnemy
@export var ray_cast_der : RayCast2D
@export var ray_cast_izq : RayCast2D
@export var ray_cast_piso_der : RayCast2D
@export var ray_cast_piso_izq : RayCast2D
@export var ray_cast_buscar_player : RayCast2D
@export var hurt_box : Hurt_Box
@export var animation : AnimatedSprite2D
var direccion_patrullaje : float = 1


func _physics_process(delta: float) -> void:
	if ray_cast_buscar_player.is_colliding():
		state_machine.change_to("StateJumpAtack")
		return
	#------Patrullaje basico--------
	aplicar_gravedad(delta)
	#Si un raycast choca con el tilemap, cambia su direccion de movimiento
	if (ray_cast_der.is_colliding() or not ray_cast_piso_der.is_colliding()) and direccion_patrullaje == 1:
		direccion_patrullaje = -1
		ray_cast_buscar_player.scale.x = -1
	if (ray_cast_izq.is_colliding() or not ray_cast_piso_izq.is_colliding()) and direccion_patrullaje == -1:
		direccion_patrullaje = 1
		ray_cast_buscar_player.scale.x = 1
	aplicar_movimiento_horizontal_basico(direccion_patrullaje, velocidad_horizontal)
	#------Patrullaje basico--------

func _process(_delta: float) -> void:
	if animation.scale.x == direccion_patrullaje:
		animation.scale.x = animation.scale.x * -1
func start() -> void:
	hurt_box.activado = false
	animation.play("IdleAnimation")
#s
