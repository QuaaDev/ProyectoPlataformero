extends StatePlayerMovimiento
@export var velocidad_horizontal : float = 100
@export var fuerza_de_salto : float = -370
func _physics_process(_delta: float) -> void:
	direction = Input.get_axis("ui_left", "ui_right")
	player.velocity.y = fuerza_de_salto
	player.velocity.x += velocidad_horizontal * direction
	print(player.velocity.x)
	state_machine.change_to("StateJumpRun")
