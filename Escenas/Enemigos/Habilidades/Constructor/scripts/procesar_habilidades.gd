extends Node
class_name procesador_habilidades##Contiene el script personalizado que lanza habilidades y sus dependencias

@export var script_a_correr : String##Almacena el script personalizado
var contenedor_script_habilidades : Node##Contiene al nodo con el script personalizado

var casteando_habilidad := false
var cd_casteo_habilidad_maximo : float##El tiempo que le toma al personaje canalizar algo
var cd_casteo_habilidad_actual : float ##Actua como un contador
var procesar_habilidades : bool = false##Actua como un interruptor para activar o desactivar
func _ready() -> void:
	contenedor_script_habilidades = Node.new()#Crea el nodo contenedor
	contenedor_script_habilidades.set_script(load(script_a_correr))#Le adjunta el script
	if contenedor_script_habilidades is ClaseAtaqueBoss:
		contenedor_script_habilidades.nodo_boss = self.get_parent()#Le deja una referencia a boss
	else:
		push_error("Script no hereda de ClaseAtaqueBoss")
	self.add_child(contenedor_script_habilidades)#Lo agrega como hijo
	if contenedor_script_habilidades.has_method("procesar_habilidades"):
		procesar_habilidades = true
	else:
		push_error("No se encontro el metodo procesar habilidades")
func _process(delta: float) -> void:
	if casteando_habilidad:#Avanza el contador
		cd_casteo_habilidad_actual += delta
	if cd_casteo_habilidad_actual > cd_casteo_habilidad_maximo:
	#Si el contador llego al maximo, termina de castear y libera al personaje
		casteando_habilidad = false
		self.get_parent().se_puede_mover = true
		#print("Termino casteo de habilidad, tiempo pasado: ",cd_casteo_habilidad_actual)
		cd_casteo_habilidad_maximo = 0
		cd_casteo_habilidad_actual = 0
	if (!casteando_habilidad and procesar_habilidades) and contenedor_script_habilidades.disponible_llamada_process:#Si no esta casteando ninguna habilidad
		contenedor_script_habilidades.procesar_habilidades()#Corre el script con las habilidades

func castear_habilidad(habilidad : habilidad_base) -> void:##Actualiza los parametros relacionados a castear una habilidad
	get_parent().se_puede_mover = false#No permite que se mueva
	casteando_habilidad = true#Activa el casteo de habilidad
	cd_casteo_habilidad_maximo = habilidad.enfriamiento_casteo_habilidad#Obtiene el cd de casteo de la habilidad
	#print(cd_casteo_habilidad_maximo)
	cd_casteo_habilidad_actual = 0.0#Reinicia el contador
