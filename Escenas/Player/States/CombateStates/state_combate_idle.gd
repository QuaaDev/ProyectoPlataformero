extends StateBase

func _physics_process(_delta: float) -> void:
	if (Input.is_action_just_pressed("click_derecho") and player.puedo_usar_parry()) and player.aplicar_input_combate:
		state_machine.change_to("StateStartParry")
		return
	elif Input.is_action_just_pressed("click_derecho") and !player.puedo_usar_parry():
		print("Parry no esta disponible por CD_Parry!")
	elif Input.is_action_just_pressed("click_derecho") and !player.aplicar_input_combate:
		print("Parry no disponible por aplicar_input_combate")
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and player.aplicar_input_combate:
		state_machine.change_to("StateAtack")
		return
