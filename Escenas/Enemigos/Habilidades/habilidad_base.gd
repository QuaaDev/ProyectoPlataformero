extends Node
class_name habilidad_base##Clase basica que se encarga de las funciones basicas de una habilidad
@export var enfriamiento_habilidad : float##Define cuanto cd tiene una habilidad
@export var enfriamiento_habilidad_transcurrido : float##Contador del tiempo transcurrido del CD
@export var escena_a_invocar : String##Almancena el UID de la escena a invocar al usar la habilidad
@export var enfriamiento_casteo_habilidad : float##El enfriamiento entre habilidades que se le aplica al boss
var _habilidad_en_enfriamiento : bool = false##Controla si la habilidad esta en enfriamiento o no
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if _habilidad_en_enfriamiento: #Si la habilidad entra en enfriamiento
		enfriamiento_habilidad_transcurrido += delta#Avanza el contador
		if enfriamiento_habilidad_transcurrido >= enfriamiento_habilidad:
			#Si el enfriamiento termina
			enfriamiento_habilidad_transcurrido = 0.0#Reinicia el contador
			_habilidad_en_enfriamiento = false#La elimina de enfriamiento

func get_habilidad_en_enfriamiento() -> bool:##Devuelve el estado actual del enfriamiento de la habilidad
	return _habilidad_en_enfriamiento

func lanzar_habilidad() -> void:
	_habilidad_en_enfriamiento = true
