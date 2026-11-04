extends StateMachine
class_name StateMachineEnemy
@export var Node_Procesar_Habs : procesador_habilidades

func _ready() -> void:
	super()
	if Node_Procesar_Habs == null:
		push_error("Ninguna referencia en Node_Procesar_Habs, el codigo va a EXPLOTAR")
