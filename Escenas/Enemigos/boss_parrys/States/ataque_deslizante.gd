extends StateBaseEnemy
var habilidad_termino : bool = false

func _physics_process(delta: float) -> void:
	aplicar_gravedad(delta)
	if entidad_hostil.is_on_floor():
		entidad_hostil.velocity.x = aplicar_friccion(entidad_hostil.velocity.x)
	if habilidad_termino:
		state_machine.change_to("IdleMovement")
		return

func start() -> void:
	habilidad_termino = false
	ref_habilidad[0].lanzar_habilidad()##Lanza sus eventos
	state_machine.Node_Procesar_Habs.castear_habilidad(ref_habilidad[0])##Lanza los eventos
	var cargar_escena = load(ref_habilidad[0].escena_a_invocar)##Carga de la memoria la habilidad
	var habilidad = cargar_escena.instantiate()##La instancia
	habilidad.eliminando_habilidad.connect(señal_disparada_tree_exit)#Conecta señal
	#-----------Informacion para el objeto de la habilidad-----------
	habilidad.origen_habilidad = entidad_hostil.global_position.x
	habilidad.destino_habilidad = entidad_hostil.player_objetivo.global_position.x
	habilidad.global_position.y = entidad_hostil.global_position.y
	#-----------Informacion para el objeto de la habilidad-----------
	entidad_hostil.get_parent().add_child(habilidad)
	
	actualizar_dir()
	entidad_hostil.global_position.x = entidad_hostil.player_objetivo.global_position.x#Se tepea al player
	entidad_hostil.velocity.x = 3000 * dir.x#Aplica fuerza extra para un deslizamiento
	
func señal_disparada_tree_exit() -> void:##Cuando la habilidad expira, actualiza el valor
	habilidad_termino = true
	
