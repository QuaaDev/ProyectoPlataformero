extends StateBaseEnemy
@export var distancia_ideal : float##Distancia ideal a mantener entre enemigo y player
@export var margen_tolerancia : float##Margen de tolerancia a distancia ideal
@export var fuerza_salto_x_raycast : float##Fuerza aplicada al hacer salto con raycast
@export var fuerza_salto_y_raycast : float##Fuerza aplicada al hacer salto con raycast
@export var distancia_ideal_ataq_deslizante : float##Distancia ideal para usar la hab
@export var margen_tolerancia_ataq_deslizante : float##Multiplicador para distancia ideal hab
var ray_cast_derecho : RayCast2D
var ray_cast_izquierdo : RayCast2D
var cantidad_vida_debe_perder : int
var contador_vida_perdida : int
@export var porcentaje_vida_perder : float
func _ready() -> void:
	super()
	entidad_hostil.aplicar_daño.connect(vida_perdida_boss)
	@warning_ignore("narrowing_conversion")
	cantidad_vida_debe_perder = entidad_hostil.vida_maxima*porcentaje_vida_perder
	ray_cast_derecho = entidad_hostil.get_node("RayCastDerecho")
	ray_cast_izquierdo = entidad_hostil.get_node("RayCastIzquierdo")

func _physics_process(delta: float) -> void:
	var distancia_yo_player := get_distancia_entre_yo_player()
	actualizar_dir()
	aplicar_gravedad(delta)
	var distancia_min := distancia_ideal - margen_tolerancia
	var distancia_max := distancia_ideal + margen_tolerancia
	
	if entidad_hostil.is_on_floor():
		if !(state_machine.Node_Procesar_Habs.casteando_habilidad):##Si se puede castear una hab
			if contador_vida_perdida >= cantidad_vida_debe_perder:
				contador_vida_perdida = 0
				state_machine.change_to("StartJumpAtack")
				return
			if !(ref_habilidad[0].get_habilidad_en_enfriamiento()) and (distancia_yo_player <= distancia_max):##Si la habilidad no esta en enfriamiento
				state_machine.change_to("TripleAtaque")
				return
			if !(ref_habilidad[1].get_habilidad_en_enfriamiento()) and dentro_del_margen_ataq_deslizante(distancia_yo_player):
				state_machine.change_to("AtaqueDeslizante")
				return
		if !(state_machine.Node_Procesar_Habs.casteando_habilidad):
			if ray_cast_derecho.is_colliding():
					#Si termina contra la pared, realiza un salto para reposicionarse
					entidad_hostil.velocity.y += -fuerza_salto_y_raycast
					entidad_hostil.velocity.x += -fuerza_salto_x_raycast
					print("Ray cast derecho chocando!!")
					return
			elif ray_cast_izquierdo.is_colliding():
				#Si termina contra la pared, realiza un salto para reposicionarse
				entidad_hostil.se_puede_mover = false
				entidad_hostil.velocity.y += -fuerza_salto_y_raycast
				entidad_hostil.velocity.x += fuerza_salto_x_raycast
				print("Ray cast izquierdo chocando!!")
				return
		movimiento_basico(distancia_yo_player,distancia_max,distancia_min)

func dentro_del_margen_ataq_deslizante(distancia_yo_player : float) -> bool:
	if (distancia_yo_player >= distancia_ideal_ataq_deslizante - margen_tolerancia_ataq_deslizante) and (distancia_yo_player<=distancia_ideal_ataq_deslizante + margen_tolerancia_ataq_deslizante):
		return true
	else:
		return false

func vida_perdida_boss(cantidad : int) -> void:
	contador_vida_perdida += cantidad
	#if cantidad_vida_perdida_contador > cantidad_vida_debe_perder_boss:


func movimiento_basico(distancia_yo_player: float, distancia_max : float,
distancia_min : float) -> void:
	if distancia_yo_player > distancia_max:
			# Muy lejos: acercarse
			entidad_hostil.velocity.x = dir.x * velocidad_horizontal
	elif distancia_yo_player < distancia_min:
		# Muy cerca: alejarse
		entidad_hostil.velocity.x = (-dir.x * velocidad_horizontal) * .85
	else:
		# Dentro de la banda: quedarse quieto
		entidad_hostil.velocity.x = 0.0
