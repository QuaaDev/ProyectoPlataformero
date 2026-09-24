extends Node
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")##Gravedad
var timer_movimiento : Timer
var nodo_boss : base_enemy
var player : Player
var distancia_minima_pelea : float = 200.0##Distancia hasta la cual se acercara el personaje
var seguir_acercandose : bool##Controla si el boss se acercara o alejara del player
var player_a_la_derecha : bool##Controla hacia que direccion esta el player
func _ready() -> void:
	nodo_boss = get_parent()#Referencia al jefazo
	await nodo_boss.ready
	player = nodo_boss.player_objetivo

func aplicar_fuerzas_movimiento(dir : Vector2, SPEED : float, delta : float, velocity : Vector2) -> Vector2:
	#print(abs(abs(player.global_position.x)-abs(nodo_boss.global_position.x)))
	donde_se_encuentra_player(dir)
	if player_a_la_derecha:
		if abs(abs(player.global_position.x)-abs(nodo_boss.global_position.x)) > (distancia_minima_pelea * 1):
			seguir_acercandose = true
		else:
			seguir_acercandose = false
	else:
		if abs(abs(player.global_position.x)-abs(nodo_boss.global_position.x)) > (distancia_minima_pelea * 1):
			seguir_acercandose = true
		else:
			seguir_acercandose = false
	
	
	if seguir_acercandose:
		if nodo_boss.se_puede_mover:
			velocity.x = dir.x*SPEED#Aplica velocidad horizontal hacia el objetivo
	if not nodo_boss.is_on_floor():#Si no esta en el piso aplica gravedad
		velocity.y += gravedad * delta
	else:#Si esta en el piso friccion
		velocity.x = velocity.x/1.2
	return velocity

func donde_se_encuentra_player(dir : Vector2):
#Actualiza el booleano que controla en que direccion se encuentra player
	if dir.x > 0:
		player_a_la_derecha = true
	else:
		player_a_la_derecha = false
