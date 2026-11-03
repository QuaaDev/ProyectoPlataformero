extends StateBaseEnemy

func _physics_process(delta: float) -> void:
	aplicar_gravedad(delta)
