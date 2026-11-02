extends StateBaseEnemy
@export var distancia_ideal : float##Distancia ideal a mantener entre enemigo y player
@export var margen_tolerancia : float##Margen de tolerancia a distancia ideal
func start() -> void:
	pass

func _physics_process(delta: float) -> void:
	var distancia_yo_player := get_distancia_entre_yo_player()
	actualizar_dir()
	aplicar_gravedad(delta)
	var distancia_min := distancia_ideal - margen_tolerancia
	var distancia_max := distancia_ideal + margen_tolerancia
	movimiento_basico(distancia_yo_player,distancia_max,distancia_min)


func movimiento_basico(distancia_yo_player: float, distancia_max : float, distancia_min : float) -> void:
	if distancia_yo_player > distancia_max:
			# Muy lejos: acercarse
			entidad_hostil.velocity.x = dir.x * velocidad_horizontal
	elif distancia_yo_player < distancia_min:
		# Muy cerca: alejarse
		entidad_hostil.velocity.x = (-dir.x * velocidad_horizontal) * .85
	else:
		# Dentro de la banda: quedarse quieto
		entidad_hostil.velocity.x = 0.0
