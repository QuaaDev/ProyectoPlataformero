extends StatePlayerMovimiento
func _physics_process(delta: float) -> void:
	if not player.is_on_floor():
		if Input.is_action_pressed("ui_accept") and player.velocity.y < 0:
			player.velocity.y += gravedad * player.jump_hold_gravity_multiplier * delta
		else:
			player.velocity.y += gravedad * delta
	else:
		state_machine.change_to("StateIdle")
		return
	direction = Input.get_axis("ui_left", "ui_right")
	aplicar_fuerza_horizontal(direction, player.speed, multiplicador_fuerza_horizontal)
	verificar_si_existe_corniza(true)
