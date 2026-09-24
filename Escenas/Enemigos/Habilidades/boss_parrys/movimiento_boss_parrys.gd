extends Node
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")##Gravedad
var timer_movimiento : Timer
var nodo_boss : base_enemy
func _ready() -> void:
	nodo_boss = get_parent()#Referencia al jefazo


func aplicar_fuerzas_movimiento(dir : Vector2, SPEED : float, delta : float, velocity : Vector2) -> Vector2:
	if nodo_boss.se_puede_mover:
		print("Memuevo")
		velocity.x = dir.x*SPEED#Aplica velocidad horizontal hacia el objetivo
	if not nodo_boss.is_on_floor():#Si no esta en el piso aplica gravedad
		velocity.y += gravedad * delta
	else:#Si esta en el piso friccion
		velocity.x = velocity.x/1.2
	return velocity
