extends StatePlayerMovimiento
@export var multiplicador_velocidad : float##Por cuanto multiplica la velocidad base
func _physics_process(delta: float) -> void:
	aplicar_gravedad(delta)
	direction = Input.get_axis("ui_left", "ui_right")
	if direction == 0:
		state_machine.change_to("StateIdle")
		return
	if Input.is_action_just_pressed("ui_accept") and player.is_on_floor():
		state_machine.change_to("StateStartJumpRun")
		return
	if !Input.is_action_pressed("run_shift"):
		state_machine.change_to("StateWalk")
		return
	player.velocity.x = direction * (player.speed * multiplicador_velocidad)
