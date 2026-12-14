extends Node
class_name func_misc
var player : Player
var impulso_tarjet : impulso_node##Almacena el impulso node que van a utilizar los movimientoState de player

func has_real_overlap(body: Node2D, Trigger : Node2D) -> bool:##Verficia si NO hay una collision fantasma
	for a in Trigger.find_children("*", "CollisionShape2D", true, false):
		var area_shape := a as CollisionShape2D
		if area_shape.disabled or area_shape.shape == null:
			continue
		for b in body.find_children("*", "CollisionShape2D", true, false):
			var body_shape := b as CollisionShape2D
			if body_shape.disabled or body_shape.shape == null:
				continue
			var parent := body_shape.get_parent()#Obtiene el nodo padre del collisionshape
			if parent is Area2D:
				continue #Si su padre es un area2D, ignora su collisionshape
			if area_shape.shape.collide(area_shape.global_transform,
					body_shape.shape, body_shape.global_transform):
				return true
	print("Ghost Collision Detected between ", body.name," and ", Trigger.name)
	return false

func search_world_administrator(origen : Node) -> administrador_mundo:##Busca al nodo administrador mundo y lo devuelve
	var current_parent = origen.get_parent()
	while true:
		if current_parent is Window:
			push_error("Se llego a root sin resultado, devolviendo error")
			break
		if current_parent is administrador_mundo:
			return current_parent
		current_parent = current_parent.get_parent()
	return null
