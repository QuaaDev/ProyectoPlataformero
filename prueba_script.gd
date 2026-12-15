extends Line2D

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("click_derecho"):
		self.add_point(get_viewport().get_mouse_position())
