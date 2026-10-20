extends StateBase

func _physics_process(_delta: float) -> void:
	state_machine.change_to("StateCombateIdle")
