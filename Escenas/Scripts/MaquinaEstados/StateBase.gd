class_name StateBase extends Node

@onready var controlled_node : Node = self.owner##Contiene referencia al nodo raiz de la escena
var state_machine:StateMachine
func _ready() -> void:
	self.process_mode = Node.PROCESS_MODE_DISABLED
#region funciones comunes
func start():
	pass

func end():
	pass
func _process(delta:float) -> void:
	pass
func _physics_process(delta: float) -> void:
	pass
func _input(event: InputEvent) -> void:
	pass
func _unhandled_input(event: InputEvent) -> void:
	pass
func _unhandled_key_input(event: InputEvent) -> void:
	pass
#endregion
