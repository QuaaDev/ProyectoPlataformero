extends StatePlayerMovimiento
#StateIdle
func _physics_process(delta: float) -> void:
	direction = Input.get_axis("ui_left", "ui_right")
	aplicar_gravedad(delta)
	if direction != 0:
		state_machine.change_to("StateWalk")
		return
	if Input.is_action_just_pressed("ui_accept") and player.is_on_floor():
		state_machine.change_to("StateStartJumpIdle")
		return
	else:
		player.velocity.x = 0

func start() -> void:
	if !player.animated_sprite_2d.animation == "idle":
			player.animated_sprite_2d.play("idle")

func mouse_interactuo_impulso(origen : impulso_node) -> bool:##No hace nada, se remplaza en el estado cuando a de ser utilizado
	print("Informacion llega al state, devuelve true")
	FuncionesMiscelaneas.impulso_tarjet = origen
	state_machine.change_to("StateStartImpulso")
	return true##Informa que si debe de lanzar el evento
