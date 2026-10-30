extends StateMachine
class_name StateMachineCombate

func _state_start() -> void:
	#prints("StateMachine",controlled_node.name, "start state", current_state.name)
	if controlled_node.has_method("cambiar_label_combat_state"):
		controlled_node.cambiar_label_combat_state(current_state.name)
	current_state.controlled_node = controlled_node
	current_state.state_machine = self
	if current_state and current_state.has_method("start"):
		current_state.start()
