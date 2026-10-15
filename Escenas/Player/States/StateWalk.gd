extends StatePlayerMovimiento
#StateWalk
var direction : float

func _physics_process(delta: float) -> void:
	aplicar_gravedad(delta)
	direction = Input.get_axis("ui_left", "ui_right")
	if direction == 0:
		state_machine.change_to("StateIdle")
		return
	player.velocity.x = direction * player.speed

func _process(_delta: float) -> void:
	if direction != 0:
		if !player.animated_sprite_2d.animation == "walk":
			player.animated_sprite_2d.play("walk")
