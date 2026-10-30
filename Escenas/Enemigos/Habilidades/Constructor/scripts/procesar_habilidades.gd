extends Node
class_name procesador_habilidades##Contiene el script personalizado que lanza habilidades y sus dependencias

@export var ref_a_entidad : base_enemy##Almacena la referencia de la entidad
var contenedor_script_habilidades : Node##Contiene al nodo con el script personalizado

var casteando_habilidad := false
var cd_casteo_habilidad_maximo : float##El tiempo que le toma al personaje canalizar algo
var cd_casteo_habilidad_actual : float ##Actua como un contador
var procesar_habilidades : bool = false##Actua como un interruptor para activar o desactivar
func _ready() -> void:
	if ref_a_entidad == null:
		push_error("Ninguna ref a la entidad que controla este nodo")
	contenedor_script_habilidades = Node.new()#Crea el nodo contenedor
	self.add_child(contenedor_script_habilidades)#Lo agrega como hijo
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

func castear_habilidad(habilidad : habilidad_base) -> void:##Actualiza los parametros relacionados a castear una habilidad
	get_parent().se_puede_mover = false#No permite que se mueva
	casteando_habilidad = true#Activa el casteo de habilidad
	cd_casteo_habilidad_maximo = habilidad.enfriamiento_casteo_habilidad#Obtiene el cd de casteo de la habilidad
	#print(cd_casteo_habilidad_maximo)
	cd_casteo_habilidad_actual = 0.0#Reinicia el contador
