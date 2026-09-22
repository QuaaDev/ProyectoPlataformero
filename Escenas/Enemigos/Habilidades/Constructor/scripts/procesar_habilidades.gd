extends Node
class_name procesador_habilidades##Contiene el script personalizado que lanza habilidades y sus dependencias

@export var script_a_correr : String
var contenedor_script_habilidades : Node
func _ready() -> void:
	contenedor_script_habilidades = Node.new()#Crea el nodo contenedor
	contenedor_script_habilidades.set_script(load(script_a_correr))#Le adjunta el script
	self.add_child(contenedor_script_habilidades)#Lo agrega como hijo
