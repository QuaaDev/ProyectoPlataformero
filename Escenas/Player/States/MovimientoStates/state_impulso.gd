extends StatePlayerMovimiento

func start() -> void:
	print("Entre a state_impulso")
	state_machine.change_to("StateFallingFromImpulso")
