extends Node

#4 y -2, 4 y -1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var administrador_mundo_node = search_world_administrator()
	administrador_mundo_node.player_entro_zona_boss.connect(disparar_evento_especial)

func disparar_evento_especial():
	print("Disparo evento")
	var tilemap : TileMapLayer = get_parent().get_parent()
	tilemap.set_cell(Vector2i(4,-2),0, Vector2i(0,0),0)
	tilemap.set_cell(Vector2i(4,-1),0, Vector2i(0,0),0)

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
