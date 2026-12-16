extends StateBaseEnemy
@export var distancia_ideal : float##Distancia ideal a mantener entre enemigo y player
@export var margen_tolerancia : float##Margen de tolerancia a distancia ideal
enum numero_ataques {DEFAULT, PRIMER, SEGUNDO, TERCERO}
var current_numero_ataques = numero_ataques.DEFAULT
func start() -> void:
	actualizar_dir()
	spawnear_ataque(ref_habilidad[0])#Spawnea el ataque
	current_numero_ataques = numero_ataques.PRIMER

func _physics_process(delta: float) -> void:
	var distancia_yo_player := get_distancia_entre_yo_player()
	actualizar_dir()
	aplicar_gravedad(delta)
	var distancia_min := distancia_ideal - margen_tolerancia
	var distancia_max := distancia_ideal + margen_tolerancia
	movimiento_basico(distancia_yo_player,distancia_max,distancia_min)
	
	if !(state_machine.Node_Procesar_Habs.casteando_habilidad):#Si se puede castear una hab
		if current_numero_ataques == numero_ataques.PRIMER and !ref_habilidad[0].get_se_puede_encadenar_habilidad():
			#Si esta pendiente disparar segundo ataque PERO no se puede encadenar ya la habilidad, cancela el lanzamiento
			state_machine.change_to("IdleMovement")
			return
		if current_numero_ataques == numero_ataques.SEGUNDO and !ref_habilidad[1].get_se_puede_encadenar_habilidad():
			#Si esta pendiente disparar tercer ataque PERO no se puede encadenar ya la habilidad, cancela el lanzamiento
			state_machine.change_to("IdleMovement")
			return
		if current_numero_ataques == numero_ataques.PRIMER:#Si es el turno del segundo ataque
			if distancia_yo_player <= distancia_max and ref_habilidad[0].get_se_puede_encadenar_habilidad():
				#Si se puede encadenar y esta a la distancia indicada
				spawnear_ataque(ref_habilidad[1])
				current_numero_ataques = numero_ataques.SEGUNDO
				return
		if current_numero_ataques == numero_ataques.SEGUNDO:#Si es el turno del tercer ataque
			if distancia_yo_player <= distancia_max and ref_habilidad[1].get_se_puede_encadenar_habilidad():
				spawnear_ataque(ref_habilidad[2])
				current_numero_ataques = numero_ataques.TERCERO
				state_machine.change_to("IdleMovement")
				return

func spawnear_ataque(ataque : habilidad_base) -> void:
	var cargar_escena = load(ataque.escena_a_invocar)#Carga la escena
	var nuevo_ataque = cargar_escena.instantiate()#La instancia
	if dir.x > 0: #Segun la direccion de player es a donde ira el ataque
		nuevo_ataque.orientacion_lanzamiento = true
	else:
		nuevo_ataque.orientacion_lanzamiento = false
	ataque.lanzar_habilidad()#Dispara los eventos de habilidad_base
	state_machine.Node_Procesar_Habs.castear_habilidad(ataque)
	entidad_hostil.add_child(nuevo_ataque)#Se le pone como hijo de boss para que siga su movimiento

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
