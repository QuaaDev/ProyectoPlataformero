extends Node2D
class_name administrador_mundo

signal transicion_nivel_terminado
signal player_entro_zona_boss
signal player_murio

@export var fps_label: Label
@onready var level_carpet: Node = $LevelCarpet
var current_level : TileMapLayer##Nivel actual
var spawn_point_list : Array[spawn_point]##Lista de los spawn point del nivel actual
@onready var player: Player
@export var negro_transicion: ColorRect
var aplicando_transicion_escena := false##Controla al nodo negrotransicion
var aumentar_alfa_transicion : bool##Controla si se muestra o esconde el negro
@export var label_skill_issue: Label
@export var vida_hud_node: vida_hud##Vida de player
@export var vida_boss_hud: ProgressBar##Vida de boss
@onready var save_system_node: save_system = $"../Save_System"
var player_con_vida : bool = true
var enemigos_muertos: Dictionary[String, Array] = {}##Datos persistentes entre niveles
#Guarda un diccionario con UID de los niveles. Cada UID tiene un array de ID de enemigos.
func _ready() -> void:
	pass
	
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

func first_time_load_level(spawn_objetive : int, level_tarjet : String) -> void:##Para la primera vez que se ejecuta administrador_nivel
	print("Cargando nivel por primera vez")
	#--------Inicializando player----------
	var new_player = load("uid://cmcsqj34xwiyc")#crea un objeto player
	player = new_player.instantiate()
	player.administrador_mundo_node = self
	player.player_a_muerto.connect(player_a_muerto)
	#--------Inicializando player----------
	var new_level = load(level_tarjet)#Carga la escena
	current_level = new_level.instantiate()#La instancia
	current_level.UID = level_tarjet
	level_carpet.add_child(current_level)#add the new level to the scene tree
	var position_spawn := search_spawn_point_tarjet(spawn_objetive)#Get information of the spawn point
	player.position = position_spawn#Update player position
	level_carpet.add_child(player)#add player to the scene tree

func load_new_level(spawn_objetive : int, level_tarjet : String) -> void:##level_tarjet es un UID
	print("Cargando nuevo nivel")
	var cargar_como_primera_vez : bool = false
	if player == null:
		print("Cargando nivel como primera vez")
		cargar_como_primera_vez = true
		var new_player = load("uid://cmcsqj34xwiyc")#crea un objeto player
		player = new_player.instantiate()
		player.administrador_mundo_node = self
		player.player_a_muerto.connect(player_a_muerto)
	vida_boss_hud.visible = false
	level_carpet.process_mode = Node.PROCESS_MODE_DISABLED
	#-------Transicion visual-----------
	aplicando_transicion_escena = true#Activa la transicion
	aumentar_alfa_transicion = true#Activa el aumentar alfa
	if !player_con_vida:#If player should revive, run this code
		label_skill_issue.visible = false
	await transicion_nivel_terminado#Await the transition of the screen
	#-------Transicion visual-----------
	spawn_point_list.clear()
	if not cargar_como_primera_vez:
		level_carpet.remove_child(player) #Quita al player del scene tree
		current_level.queue_free()#Queue free the last level
	var new_level = load(level_tarjet)#Carga la escena
	current_level = new_level.instantiate()#La instancia
	current_level.UID = level_tarjet
	level_carpet.add_child(current_level)#add the new level to the scene tree
	var position_spawn := search_spawn_point_tarjet(spawn_objetive)#Get information of the spawn point
	player.position = position_spawn#Update player position
	save_system_node.create_save(level_tarjet, spawn_objetive)
	if !player_con_vida:
		player_con_vida = true
		player.revivir()#revive the player
	level_carpet.process_mode = Node.PROCESS_MODE_INHERIT
	level_carpet.add_child(player)#add player to the scene tree
	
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

func limpiar_escena() -> void:
	for i in level_carpet.get_children():
		i.call_deferred("queue_free")

func player_a_muerto() -> void:
	player_con_vida = false
	aplicando_transicion_escena = true
	aumentar_alfa_transicion = true
	label_skill_issue.visible = true
	player_murio.emit()

func registrar_enemigo_muerto(nivel : NivelManager, enemigo : base_enemy) -> void:
	#enemigos_muertos: Dictionary[String, Array]
	var UID = nivel.UID.trim_prefix("uid://")#Le saca el prefijo
	if enemigo.persistent_id == -1:
		push_error(enemigo.name," Tiene persistent id -1, Asignale una id no seas gil")
	if not enemigos_muertos.has(UID):#Si no existe el UID del nivel almacenado, lo almacena
		enemigos_muertos[UID] = []
	if not enemigos_muertos[UID].has(enemigo.persistent_id):#Si no existe el ID del enemigo, lo almacena
		enemigos_muertos[UID].append(enemigo.persistent_id)
	print(enemigos_muertos)

func verificar_enemigo_muerto(nivel : NivelManager, enemigo : base_enemy) -> bool:##Verifica si existen los datos de enemigo muerto
	var uid := nivel.UID.trim_prefix("uid://")
	if enemigo.persistent_id == -1:
		push_error(enemigo.name," Tiene persistent id -1, Asignale una id no seas gil")
	return enemigos_muertos.has(uid) and enemigos_muertos[uid].has(enemigo.persistent_id)
