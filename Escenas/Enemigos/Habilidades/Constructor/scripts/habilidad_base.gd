extends Node
class_name habilidad_base##Clase basica que se encarga de las funciones basicas de una habilidad
@export var escena_a_invocar : String##Almancena el UID de la escena a invocar al usar la habilidad
#----------Enfriamiento habilidad---------------
@export var enfriamiento_habilidad : float##Define cuanto cd tiene una habilidad
@export var enfriamiento_habilidad_transcurrido : float##Contador del tiempo transcurrido del CD
@export var enfriamiento_casteo_habilidad : float##El enfriamiento entre habilidades que se le aplica al boss
var _habilidad_en_enfriamiento : bool = false##Controla si la habilidad esta en enfriamiento o no
#----------Enfriamiento habilidad---------------
#-------Encadenado Habilidades--------------------
#Sirve para hacer que el lanzamiento de esta habilidad permita que una habilidad dependiente de esta se pueda lanzar
#Pocos segundos despues de que esta fue lanzada.
var _se_puede_encadenar_habilidad : bool = false##Controla si se puede encadenar una habilidad que dependa de esta
@export var tiempo_maximo_encadenar : float##Define cuanto tiempo maximo puede pasar para que cuente como habilidad encadenada
var _tiempo_actual_encadenado : float##Contador de tiempo_maximo_encadenar
#-------Encadenado Habilidades--------------------
func _process(delta: float) -> void:
	#-------Enfriamiento Habilidad--------------
	if _habilidad_en_enfriamiento: #Si la habilidad entra en enfriamiento
		enfriamiento_habilidad_transcurrido += delta#Avanza el contador
		if enfriamiento_habilidad_transcurrido >= enfriamiento_habilidad:
			#Si el enfriamiento termina
			enfriamiento_habilidad_transcurrido = 0.0#Reinicia el contador
			_habilidad_en_enfriamiento = false#La elimina de enfriamiento
	#-------Enfriamiento Habilidad--------------
	#------------Encadenamiento Habilidad-----------------
	if _se_puede_encadenar_habilidad:
		_tiempo_actual_encadenado += delta#Avanza el contador
		if tiempo_maximo_encadenar == 0.0:
			print("No hay encadenado configurado, salteando encadenado.")
			_se_puede_encadenar_habilidad = false
		if _tiempo_actual_encadenado >= tiempo_maximo_encadenar:
			#Resetea los controladores
			_se_puede_encadenar_habilidad = false
			_tiempo_actual_encadenado = 0.0

func get_habilidad_en_enfriamiento() -> bool:##Devuelve el estado actual del enfriamiento de la habilidad
	return _habilidad_en_enfriamiento
func get_se_puede_encadenar_habilidad() -> bool:##Devuelve el estado actual de si se puede encadenar la habilidad
	return _se_puede_encadenar_habilidad
func lanzar_habilidad() -> void:##Lanza la habilidad y deja la habilidad en enfriamiento
	_habilidad_en_enfriamiento = true
	_se_puede_encadenar_habilidad = true
