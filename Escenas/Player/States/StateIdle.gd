extends StatePlayerMovimiento
#StateIdle
var direction : float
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

func _process(_delta: float) -> void:
	if direction == 0:
		if !player.animated_sprite_2d.animation == "idle":
			player.animated_sprite_2d.play("idle")
