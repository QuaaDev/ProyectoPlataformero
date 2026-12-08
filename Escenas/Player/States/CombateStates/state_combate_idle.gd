extends StateBase

func _physics_process(_delta: float) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and player.aplicar_input_combate:
		state_machine.change_to("StateAtack")
		return

func _unhandled_input(event: InputEvent) -> void:
	#impulso_node puede quemar este input
	if not event.is_action_pressed("click_derecho"):##Si no es click derecho
		return
	if not player.aplicar_input_combate:#Si no se puede aplicar input combate
		print("Parry no disponible por aplicar_input_combate")
	elif not player.puedo_usar_parry():#Si el parry esta en cd
		print("Parry no esta disponible por CD_Parry!")
	else:
		state_machine.change_to("StateStartParry")#Si todo lo anterior no se cumple, puede usar el parry
