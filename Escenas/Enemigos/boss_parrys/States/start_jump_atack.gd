extends StateBaseEnemy
@export var y_tarjet : float

func _physics_process(_delta: float) -> void:
	if entidad_hostil.global_position.y > y_tarjet:
		entidad_hostil.velocity.y += velocidad_vertical
	else:
		state_machine.change_to("FallingJumpAtack")

func start() -> void:
	entidad_hostil.velocity.x = 0
func end() -> void:
	entidad_hostil.velocity.y = 0
