extends Node2D
class_name administrador_mundo

signal transicion_nivel_terminado
signal player_entro_zona_boss

@onready var fps_label: Label = $"CanvasLayer/FPS-Label"
@onready var level_carpet: Node = $LevelCarpet
var current_level : TileMapLayer##Nivel actual
var spawn_point_list : Array[spawn_point]##Lista de los spawn point del nivel actual
@onready var player: Player = $LevelCarpet/Player
@onready var negro_transicion: ColorRect = $CanvasLayer/ContainerTransicion/NegroTransicion
var aplicando_transicion_escena := false##Controla al nodo negrotransicion
var aumentar_alfa_transicion : bool##Controla si se muestra o esconde el negro
@onready var label_skill_issue: Label = $CanvasLayer/SkillIssue
@onready var vida_hud_node: vida_hud = $CanvasLayer/VidaHud##Vida de player
@onready var vida_boss_hud: ProgressBar = $CanvasLayer/VidaBoss/ProgressBar##Vida de boss
@onready var save_system_node: save_system = $Save_System
@onready var load_last_save: Button = $CanvasLayer/LoadLastSave


var player_con_vida : bool = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_level = level_carpet.get_node("Nivel1") #<---- tengo que hacer mas modular esto
	player.administrador_mundo_node = self#Deja una referencia de si mismo a player
	player.tree_entered.connect(player_tree_entered)
	player.tree_exited.connect(player_tree_exited)
	player.player_a_muerto.connect(player_a_muerto)
	load_last_save.pressed.connect(save_system_node.load_save)
	player_tree_entered()#Lanza la señal para los spawn points, esto deberia de ser mas modular y automatico
	
func _process(_delta: float) -> void:
	fps_label.text = "FPS " + str(Engine.get_frames_per_second())
	#-----------------------------
	if aplicando_transicion_escena:#Si hay que aplicar la transicion
		if aumentar_alfa_transicion:#Si hay que aumentar alfa
			negro_transicion.color += Color(0.0, 0.0, 0.0, 0.05)#Aumenta alfa
			if negro_transicion.color.a >= 1.0:#Si llega el limite, deja de aumentarlo
				emit_signal("transicion_nivel_terminado")
				aumentar_alfa_transicion = false
		elif player_con_vida:#Si hay que disminuir alfa
			#Si el player esta muerto, no vuelve a mostrar la pantalla
			negro_transicion.color -= Color(0.0, 0.0, 0.0, 0.05)#Disminuye alfa
			if negro_transicion.color.a <= 0:#Si llega al limite, deja de disminuirlo
				emit_signal("transicion_nivel_terminado")
				aplicando_transicion_escena = false#Termina la transicion
	#--------------------------

func load_new_level(spawn_objetive : int, level_tarjet : String) -> void:##level_tarjet es un UID
	#level_carpet.process_mode = Node.PROCESS_MODE_DISABLED
	print("Cargando nuevo nivel")
	vida_boss_hud.visible = false
	level_carpet.process_mode = Node.PROCESS_MODE_DISABLED
	#-------Transicion visual-----------
	aplicando_transicion_escena = true#Activa la transicion
	aumentar_alfa_transicion = true#Activa el aumentar alfa
	if !player_con_vida:#If player should revive, run this code
		load_last_save.visible = false
		label_skill_issue.visible = false
		#player.call_deferred("revivir")
		#get_tree().process_frame.connect(player.revivir, CONNECT_ONE_SHOT)
		#player.revivir()
	await transicion_nivel_terminado#Await the transition of the screen
	#-------Transicion visual-----------
	spawn_point_list.clear()
	level_carpet.remove_child(player) #Quita al player del scene tree
	current_level.queue_free()#Queue free the last level
	var new_level = load(level_tarjet)#Carga la escena
	current_level = new_level.instantiate()#La instancia
	level_carpet.add_child(current_level)#add the new level to the scene tree
	var position_spawn := search_spawn_point_tarjet(spawn_objetive)#Get information of the spawn point
	player.position = position_spawn#Update player position
	#await get_tree().process_frame#Espera un frame para evitar bugs de colisiones infinitas
	save_system_node.create_save(level_tarjet, spawn_objetive)
	if !player_con_vida:
		#await get_tree().physics_frame
		player_con_vida = true
		player.revivir()#revive the player
	level_carpet.process_mode = Node.PROCESS_MODE_INHERIT
	level_carpet.add_child(player)#add player to the scene tree
	player.force_update_transform()
	print("----Print Transicion-----")
	print("COLISION frame_fisico=", Engine.get_physics_frames(), " frame=", Engine.get_process_frames(), " pos_player=", player.global_position)
	print_stack()
	print("----Print Transicion-----")
	
func search_spawn_point_tarjet(ID : int) -> Vector2:
	#El ID elige la ubicacion del spawn
	var administrador_spawn := current_level.get_node("administrador_spawn_point")
	#Obtiene referencia al administrador_spawn_point
	for i : spawn_point in administrador_spawn.get_children():#Explora sus hijos en busca del ID
		if i.ID_spawn == ID:#Si coincide el ID, lo devuelve
			#print("Devolviendo posicion ",i.position)
			return i.position
	push_error("SpawnPoint no encontrado, ID insertado: "+str(ID))
	return Vector2(0,0)
func player_tree_exited()->void:
	print("Saliendo")

func player_tree_entered() -> void:
	print("Entrando")
	for i in spawn_point_list:#Informa a los spawn de que player entro a la escena
		i.player_tree_entered()
func player_a_muerto() -> void:
	load_last_save.visible = true
	player_con_vida = false
	aplicando_transicion_escena = true
	aumentar_alfa_transicion = true
	label_skill_issue.visible = true
