extends StateBaseEnemy

func _physics_process(delta: float) -> void:
	aplicar_gravedad(delta)
	if entidad_hostil.is_on_floor():
		state_machine.change_to("ExecuteJumpAtack")

func start() -> void:
	var distancia_salto = get_distancia_entre_yo_player()
	actualizar_dir()
	entidad_hostil.velocity.x = (distancia_salto * dir.x) * 1.6
