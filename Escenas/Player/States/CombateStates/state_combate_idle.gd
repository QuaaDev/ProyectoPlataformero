extends StateBase

func _physics_process(_delta: float) -> void:
	if (Input.is_action_just_pressed("click_derecho") and player.puedo_usar_parry()) and player.aplicar_input_combate:
		state_machine.change_to("StateStartParry")
		return
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and player.aplicar_input_combate:
		state_machine.change_to("StateAtack")
		return
