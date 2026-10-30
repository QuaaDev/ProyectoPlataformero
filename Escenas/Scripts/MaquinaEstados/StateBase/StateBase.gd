class_name StateBase extends Node

@onready var controlled_node : Node = self.owner##Contiene referencia al nodo raiz de la escena
var player : Player
var state_machine:StateMachine
var entidad_hostil : base_enemy
func _ready() -> void:
	self.process_mode = Node.PROCESS_MODE_DISABLED
	if controlled_node is Player:
		player = controlled_node
	if controlled_node is base_enemy:
		entidad_hostil = controlled_node
