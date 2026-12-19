extends CharacterBody2D
class_name base_enemy

signal aplicar_daño(cantidad : int)##Envia informacion a eventos relacionados al daño recibido
signal llego_al_suelo##Envia informacion a eventos que dependen de tocar el suelo
signal he_muerto(objeto : base_enemy)
@export var SPEED : float =  200.0##Velocidad
@export var soy_un_boss : bool = false##Define si se le trata o no como un boss
@export var barra_de_vida : ProgressBar##Barra de vida del enemigo
@export var persistent_id : int = -1##ID unico de esta unidad dentro del nivel
@export var asignar_automaticamente_id : bool = true
#----------Movimiento-------------
var player_objetivo : Player##Objetivo player
var agent: NavigationAgent2D##Agente de navegacion
var agent_precargado = preload("uid://btnpry8hne5cr")##Precarga al agente de navegacion
var timer_precargado = preload("uid://cbn74ikotcjfv")
var timer: Timer##Timer de navegacion
var label_state : Label
#----------Movimiento-------------
@export var vida_maxima : int##Vida maxima del boss
var vida_actual : int##Vida actual del boss
var vida_boss_hud : ProgressBar##Referencia al progress bar
func _ready() -> void:
	#Instancia el agente de navegacion
	agent = agent_precargado.instantiate()
	self.add_child(agent)
	#Instancia el agente de navegacion
	#Instancia el timer del agente
	timer = timer_precargado.instantiate()
	self.add_child(timer)
	#Instancia el timer del agente
	#---------Actualiza los collision layer------
	self.set_collision_layer_value(3,true)
	self.set_collision_layer_value(1,false)
	self.set_collision_mask_value(1,true)
	#---------Actualiza los collision layer------
	vida_actual = vida_maxima#Define su vida actual
	var administrador_mundo_node = FuncionesMiscelaneas.search_world_administrator(self)#Obtiene a administrador
	if !administrador_mundo_node.is_node_ready():
		await administrador_mundo_node.ready#Espera su ready
	if self.has_node("LabelState"):
		label_state = get_node("LabelState")
	else:
		label_state = Label.new()
		self.add_child(label_state)
	if soy_un_boss:#Procesos de ser un boss
		self.process_mode = Node.PROCESS_MODE_DISABLED#Espera a la señal para activar al boss
		administrador_mundo_node.player_entro_zona_boss.connect(player_entro_zona_boss)
		vida_boss_hud = administrador_mundo_node.vida_boss_hud#Obtiene referencia al progress bar
		vida_boss_hud.max_value = vida_maxima#Define su max value
		vida_boss_hud.value = vida_maxima#Define su value
		vida_boss_hud.visible = true
	elif barra_de_vida != null:
		barra_de_vida.max_value = vida_maxima
		barra_de_vida.value = vida_maxima
	else:
		push_error("No hay barra de vida conectada a esta entidad")
	player_objetivo = administrador_mundo_node.player#Obtiene referencia de player
	agent.target_position = player_objetivo.global_position#Establece el objetivo del nav
	timer.timeout.connect(timeout)#Conecta el timer
	timer.start()#Lo empieza
	self.aplicar_daño.connect(_recibir_daño)
func _physics_process(_delta):
	move_and_slide()

func obtener_dir() -> Vector2:##Da la direccion a la que esta player
	return to_local(agent.get_next_path_position()).normalized()

func _recibir_daño(cantidad : int):
	vida_actual -= cantidad#Pierde vida
	if soy_un_boss:
		vida_boss_hud.value = vida_actual#Actualiza el hud de su vida
	elif barra_de_vida != null:
		barra_de_vida.value = vida_actual
	if vida_actual <= 0:
		morir()

func timeout():
	agent.target_position = player_objetivo.global_position
	timer.start()

func cambiar_label_state(text : String) -> void:##Cambia el label del state
	label_state.text = text
func player_entro_zona_boss() -> void:
	self.process_mode = Node.PROCESS_MODE_INHERIT
func morir() -> void:
	#Deberia de ponerle algun argumento para diferenciar cuando es morir por player o por orden de NivelManager
	he_muerto.emit(self)#Notifica que esta entidad murio
	if soy_un_boss:
		vida_boss_hud.visible = false
	self.visible = false
	self.process_mode = Node.PROCESS_MODE_DISABLED
