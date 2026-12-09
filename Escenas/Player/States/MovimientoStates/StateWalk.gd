extends StatePlayerMovimiento
#StateWalk
func _physics_process(delta: float) -> void:
	aplicar_gravedad(delta)
	direction = Input.get_axis("ui_left", "ui_right")
	if direction == 0:
		state_machine.change_to("StateIdle")
		return
	if Input.is_action_just_pressed("ui_accept") and player.is_on_floor():
		state_machine.change_to("StateStartJumpWalk")
		return
	if Input.is_action_pressed("run_shift") and player.is_on_floor():
		state_machine.change_to("StateRun")
		return
	aplicar_fuerza_horizontal(direction, player.speed, multiplicador_fuerza_horizontal)

func start() -> void:
	if !player.animated_sprite_2d.animation == "walk":
			player.animated_sprite_2d.play("walk")

func mouse_interactuo_impulso(origen : impulso_node) -> bool:##No hace nada, se remplaza en el estado cuando a de ser utilizado
	print("Informacion llega al state, devuelve true")
	FuncionesMiscelaneas.impulso_tarjet = origen
	state_machine.change_to("StateStartImpulso")
	return true##Informa que si debe de lanzar el evento
