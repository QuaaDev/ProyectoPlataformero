extends Node
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")##Gravedad
var timer_movimiento : Timer
var nodo_boss : base_enemy
var player : Player
var distancia_minima_pelea : float = 250.0##Distancia hasta la cual se acercara el personaje
var seguir_acercandose : bool##Controla si el boss se acercara o alejara del player
var player_a_la_derecha : bool##Controla hacia que direccion esta el player
var ray_cast_derecho : RayCast2D
var ray_cast_izquierdo : RayCast2D
func _ready() -> void:
	nodo_boss = get_parent()#Referencia al jefazo
	await nodo_boss.ready
	player = nodo_boss.player_objetivo
	ray_cast_derecho = nodo_boss.get_node("RayCastDerecho")
	ray_cast_izquierdo = nodo_boss.get_node("RayCastIzquierdo")

func aplicar_fuerzas_movimiento(dir : Vector2, SPEED : float, delta : float, velocity : Vector2) -> Vector2:
	#print(abs(abs(player.global_position.x)-abs(nodo_boss.global_position.x)))
	var distancia_entre_boss_player : float = abs(abs(player.global_position.x)-abs(nodo_boss.global_position.x))
	donde_se_encuentra_player(dir)
	if !saltando_al_player and !aplicar_deslizamiento and !detener_movimiento_deslizamiento:
		if ray_cast_derecho.is_colliding() and nodo_boss.se_puede_mover:
			#Si termina contra la pared, realiza un salto para reposicionarse
			nodo_boss.se_puede_mover = false
			velocity.y += -200
			velocity.x += -1000
			print("Ray cast derecho chocando!!")
		elif ray_cast_izquierdo.is_colliding() and nodo_boss.se_puede_mover:
			#Si termina contra la pared, realiza un salto para reposicionarse
			nodo_boss.se_puede_mover = false
			velocity.y += -200
			velocity.x += 1000
			print("Ray cast izquierdo chocando!!")
		if !(nodo_boss.se_puede_mover) and nodo_boss.is_on_floor():
			nodo_boss.se_puede_mover = true
		#if abs(abs(player.global_position.x)-abs(nodo_boss.global_position.x)) > (distancia_minima_pelea * 1):
		##Consigue la distancia entre el player y el boss. Buscara mantener la distancia definida por "distanciaminimapelea"
			#seguir_acercandose = true
		#else:
			#seguir_acercandose = false

		#if seguir_acercandose:
			#if nodo_boss.se_puede_mover:
				#velocity.x = dir.x*SPEED#Aplica velocidad horizontal hacia el objetivo
		#else:
			##Si no se tiene que seguir acercando
			#if (abs(abs(player.global_position.x)-abs(nodo_boss.global_position.x)) < ((distancia_minima_pelea * 1)/1.7)) and nodo_boss.se_puede_mover:
				##Si la distancia entre player y boss es menor a distancia_minima/1.7 y el boss se puede mover:
				#velocity.x = (dir.x*(SPEED)) * -1
				##El boss se empieza a alejar del player
	elif saltando_al_player:
		if elevarse_salto:
			velocity.y -= salto_velocidad * delta
			if nodo_boss.global_position.y <= -500:
				elevarse_salto = false
		else:
			var velocidad_a_aplicar =(player.global_position.x - nodo_boss.global_position.x) * 1.6
			velocity.x = velocidad_a_aplicar
			if nodo_boss.is_on_floor():
				saltando_al_player = false
				nodo_boss.llego_al_suelo.emit()
	elif aplicar_deslizamiento:
		nodo_boss.global_position = player.global_position#Se tepea al player
		velocity.x = 3000 * dir.x#Aplica fuerza extra para un deslizamiento
		aplicar_deslizamiento = false
		detener_movimiento_deslizamiento = true#Detiene el movimiento pa mas flooow
	if not nodo_boss.is_on_floor() and !elevarse_salto and !detener_movimiento_deslizamiento:#Si no esta en el piso aplica gravedad y si no esta saltando
		velocity.y += gravedad * delta
	else:#Si esta en el piso friccion
		velocity.x = velocity.x/1.2
	if (velocity.x < 1.0 and velocity.x > -1.0) and detener_movimiento_deslizamiento:
		detener_movimiento_deslizamiento = false
	return velocity

var saltando_al_player : bool = false
var elevarse_salto : bool = false
var salto_velocidad : float = 100.0
func saltar_al_player() -> void:
	#print("Realizo la saltacion!")
	saltando_al_player = true
	elevarse_salto = true

var aplicar_deslizamiento : bool = false
var detener_movimiento_deslizamiento : bool = false
func deslizarse_al_player():
	aplicar_deslizamiento = true
func donde_se_encuentra_player(dir : Vector2):
#Actualiza el booleano que controla en que direccion se encuentra player
	if dir.x > 0:
		player_a_la_derecha = true
	else:
		player_a_la_derecha = false
