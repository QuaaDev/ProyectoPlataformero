extends StatePlayerMovimiento

@export var fuerza_impulso : float##La fuerza que se aplicara al impulso
var impulso_aplicado : bool##Bandera para saber si se aplico el impulso
func start() -> void:
	print("Entre a state falling from blabla")
	impulso_aplicado = false

func _input(event: InputEvent) -> void:
	#--------Claude-----------
	if event.is_action_pressed("click_derecho") and not impulso_aplicado:
		var mouse_global_position: Vector2 = player.get_global_mouse_position()
		var direccion: Vector2 = player.global_position.direction_to(mouse_global_position)
		#Obtiene la direccion normalizada entre player y el mouse
		aplicar_fuerza_direccional(direccion, fuerza_impulso)
		impulso_aplicado = true
		get_viewport().set_input_as_handled()
		#-----activa la animacion-------
		FuncionesMiscelaneas.impulso_tarjet.play_end_impulso(mouse_global_position.direction_to(player.global_position).angle())
		#A impulso tarjet, le envia la informacion de cuantos grados debe de rotar segun la posicion del mouse
		#Y del player. Luego impulso reproduce su animacion
		
	#--------Claude-----------
func _physics_process(delta: float) -> void:
	if player.is_on_floor():
		#Cuando llega al piso, actualiza el estado
		state_machine.change_to("StateIdle")
		return
	if impulso_aplicado:
		aplicar_gravedad(delta)

func mouse_interactuo_impulso(origen : impulso_node) -> bool:##No hace nada, se remplaza en el estado cuando a de ser utilizado
	print("Informacion llega al state, devuelve true")
	FuncionesMiscelaneas.impulso_tarjet = origen
	state_machine.change_to("StateStartImpulso")
	return true##Informa que si debe de lanzar el evento
