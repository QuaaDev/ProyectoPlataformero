extends StatePlayerMovimiento

func start() -> void:
	print("Entre a state falling from blabla")
	state_machine.change_to("StateIdle")
