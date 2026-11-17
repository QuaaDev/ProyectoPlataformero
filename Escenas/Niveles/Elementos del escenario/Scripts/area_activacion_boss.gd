extends Area2D

var administrador_mundo_node : administrador_mundo
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	administrador_mundo_node = search_world_administrator()
	self.body_entered.connect(player_body_entered)

func player_body_entered(body : Node2D) -> void:
	if body is Player:
		print("----Print trigger-----")
		prints("trigger position",self.global_position," and player position: ", body.global_position)
		print("----Print trigger-----")
		#print("Player entro")
		administrador_mundo_node.emit_signal("player_entro_zona_boss")
		self.queue_free()

func search_world_administrator() -> administrador_mundo:
	#Busca al nodo administrador mundo
	var current_parent = self.get_parent()
	while true:
		if current_parent is Window:
			push_error("Se llego a root sin resultado, devolviendo error")
			break
		if current_parent is administrador_mundo:
			return current_parent
		current_parent = current_parent.get_parent()
	return null
