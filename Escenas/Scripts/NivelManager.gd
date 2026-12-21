@tool
extends TileMapLayer

class_name NivelManager
@export_tool_button("Asignar IDs únicos", "Reload") var assign_button = asignar_id
var UID : String##UID de este nivel. AdministradorMundo le asigna esta informacion al cargar la escena
var administrador_mundo_node :administrador_mundo

func asignar_id() -> void:
	var ID_a_poner : int = 0
	var ID_reservados : Array[int]
	var objetos_enemigos : Array[base_enemy]
	for objeto in find_children("*", "", true, true):
	#Recolecta todos los objetos base enemy
		if objeto is base_enemy:
			objetos_enemigos.append(objeto)
	for objeto in objetos_enemigos:
		#Primero se maneja a los que tienen ID reservados
		if not objeto.asignar_automaticamente_id:
			if objeto.persistent_id in ID_reservados:
				push_error("Objeto ",objeto.name," no tiene asignacion automatica Y tiene un ID ya reservado por otro objeto.")
			else:
				ID_reservados.append(objeto.persistent_id)
				prints(objeto.name,"ID reservado cargado",str(objeto.persistent_id))
	for objeto in objetos_enemigos:
		#Luego se maneja los que tienen ID automaticos
		if objeto.asignar_automaticamente_id:
			while ID_a_poner in ID_reservados:
				#Mientras el ID a colocar ya este reservado, avanza en 1 el contador
				ID_a_poner += 1
			objeto.persistent_id = ID_a_poner
			ID_a_poner += 1
			prints(objeto.name,"se le asigno el id",objeto.persistent_id)
	EditorInterface.mark_scene_as_unsaved()

func _ready() -> void:
	if Engine.is_editor_hint():#Evita que el editor corra ready
		return
	administrador_mundo_node = FuncionesMiscelaneas.search_world_administrator(self)
	for objeto in find_children("*", "base_enemy", true, true):
		var enemigo := objeto as base_enemy
		if administrador_mundo_node.verificar_enemigo_muerto(self,enemigo):
			#Si el enemigo ya fue almacenado como muerto, lo mata al cargar el nivel
			enemigo.morir()
			continue
		enemigo.he_muerto.connect(enemigo_muerto)
		
		
		
		
func enemigo_muerto(objeto : base_enemy) -> void:##Recibe informacion de que enemigo murio
	administrador_mundo_node.registrar_enemigo_muerto(self,objeto)
