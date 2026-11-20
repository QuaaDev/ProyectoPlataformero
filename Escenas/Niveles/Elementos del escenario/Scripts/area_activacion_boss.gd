extends Area2D

var administrador_mundo_node : administrador_mundo
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	await get_tree().process_frame
	administrador_mundo_node = FuncionesMiscelaneas.search_world_administrator(self)
	self.body_entered.connect(player_body_entered)

func player_body_entered(body : Node2D) -> void:
	if body is Player:
		if FuncionesMiscelaneas.has_real_overlap(body,self):
			administrador_mundo_node.emit_signal("player_entro_zona_boss")
			self.queue_free()
