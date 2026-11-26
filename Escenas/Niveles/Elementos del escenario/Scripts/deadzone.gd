extends Area2D

func _ready() -> void:
	self.body_entered.connect(on_body_entered)

func on_body_entered(body : Node2D) -> void:
	if body is Player or body is base_enemy:
		if FuncionesMiscelaneas.has_real_overlap(body, self):
			print("Medisparo")
			body.morir()
