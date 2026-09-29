extends Node
class_name ClaseAtaqueBoss##Contiene herramientas predeterminadas que los scripts necesitan.

var nodo_boss : base_enemy##Almacena el nodo del boss
#Procesar_habilidades da la referencia
var disponible_llamada_process : bool = true##Controla si se puede llamar la funcion de procesar_habilidades()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
