extends StatePlayerMovimiento

func _physics_process(_delta: float) -> void:
	player.velocity.y = player.jump_velocity
	state_machine.change_to("StateIdleJump")
