class_name StateMachine extends Node
@onready var controlled_node = self.owner##Contiene referencia al nodo raiz de la escena
var player : Player
var entidad_hostil : base_enemy
@export var default_state : StateBase
#https://www.youtube.com/watch?v=bX-C6C03Jnc
var current_state:StateBase = null
func _ready() -> void:
	if default_state == null:
		push_error("Ningun estado default definido, el codigo va a EXPLOTAR")
	call_deferred("_state_default_start")
	if controlled_node is Player:
		player = controlled_node
	if controlled_node is base_enemy:
		entidad_hostil = controlled_node
func _state_default_start() -> void:
	current_state = default_state
	_state_start()

func _state_start() -> void:
	#prints("StateMachine",controlled_node.name, "start state", current_state.name)
	if controlled_node.has_method("cambiar_label_state"):
		controlled_node.cambiar_label_state(current_state.name)
	current_state.controlled_node = controlled_node
	current_state.state_machine = self
	if current_state and current_state.has_method("start"):
		current_state.start()

func change_to(new_state:String) -> void:
	if current_state and current_state.has_method("end"):
		current_state.end()
	current_state = get_node(new_state)
	_state_start()
func get_current_state() -> StateBase:
	return current_state
#region metodos que se ejecutan solitos

func _process(delta:float) -> void:
	if current_state and current_state.has_method("_process"):
		current_state._process(delta)
func _physics_process(delta: float) -> void:
	if current_state and current_state.has_method("_physics_process"):
		current_state._physics_process(delta)
func _input(event: InputEvent) -> void:
	if current_state and current_state.has_method("_input"):
		current_state._input(event)
func _unhandled_input(event: InputEvent) -> void:
	if current_state and current_state.has_method("_unhandled_input"):
		current_state._unhandled_input(event)
func _unhandled_key_input(event: InputEvent) -> void:
	if current_state and current_state.has_method("_unhandled_key_input"):
		current_state._unhandled_key_input(event)
	
#endregion
