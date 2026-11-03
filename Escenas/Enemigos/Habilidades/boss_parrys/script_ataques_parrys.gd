extends ClaseAtaqueBoss
@onready var PrimerAtaque: habilidad_base = $"../HabilidadesCarpet/PrimerAtaque"
@onready var SegundoAtaque: habilidad_base = $"../HabilidadesCarpet/SegundoAtaque"
@onready var TercerAtaque: habilidad_base = $"../HabilidadesCarpet/TercerAtaque"
@onready var ataque_salto: habilidad_base = $"../HabilidadesCarpet/AtaqueSalto"
@onready var AtaqueDeslizante: habilidad_base = $"../HabilidadesCarpet/AtaqueDeslizante"

@onready var ataque_en_salto_load = load(ataque_salto.escena_a_invocar)#La carga se hace antes para evitar lag
var distancia_minima_pelea : float = 300
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nodo_boss.aplicar_daño.connect(vida_perdida_boss)
	#AtaqueDeslizante.lanzar_habilidad() ##Se lanza para que no lo use inmediatamente al inicio
	@warning_ignore("narrowing_conversion")
	cantidad_vida_debe_perder_boss = nodo_boss.vida_maxima*.25

func spawnear_ataque(ataque : habilidad_base) -> void:
	var cargar_escena = load(ataque.escena_a_invocar)#Carga la escena
	var nuevo_ataque = cargar_escena.instantiate()#La instancia
	if nodo_boss.dir.x > 0: #Segun la direccion de player es a donde ira el ataque
		nuevo_ataque.orientacion_lanzamiento = true
	else:
		nuevo_ataque.orientacion_lanzamiento = false
	nodo_boss.add_child(nuevo_ataque)#Se le pone como hijo de boss para que siga su movimiento

func procesar_habilidades() -> void:
	var distancia_entre_boss_y_player = abs(abs(nodo_boss.player_objetivo.global_position.x)-abs(nodo_boss.global_position.x))##el nombre dice todo
	if ataque_salto_disponible:
		#Si puede hacer el ataque en salto, lo hace
		nodo_boss.get_node("nodo_movimiento").saltar_al_player()
		ataque_salto_disponible = false
	elif ejecutando_ataque_salto:#Si se esta ejecutando
		disponible_llamada_process = false##Desactiva las llamadas de process
		await nodo_boss.llego_al_suelo##Espera a llegar al suelo
		var habilidad = ataque_en_salto_load.instantiate()#Instancia la hab
		habilidad.global_position = nodo_boss.global_position#Actualiza su posicion
		nodo_boss.get_parent().add_child(habilidad)#La agrega como hijo del nivel
		ejecutando_ataque_salto = false
		disponible_llamada_process = true##Activa las llamadas
		#Aca se ejecuta la hab


	elif ((distancia_entre_boss_y_player < (1000.0 * 1)) and (distancia_entre_boss_y_player > (500.0 * 1))) and !(AtaqueDeslizante.get_habilidad_en_enfriamiento()):##AtaqueDeslizante
		print("LANZO ATAQUE DEZZZZLIZANTE, distancia a player: ",distancia_entre_boss_y_player)
		pass

	elif distancia_entre_boss_y_player < (distancia_minima_pelea * 1):
		#Si se encuentra dentro del rango de ataque
		pass


var cantidad_vida_debe_perder_boss : int#La cantidad de vida que debe perder el boss para activar la hab
var cantidad_vida_perdida_contador : int
var ataque_salto_disponible : bool = false#Controladores
var ejecutando_ataque_salto : bool = false#Controladores
func vida_perdida_boss(cantidad : int) -> void:
	cantidad_vida_perdida_contador += cantidad
	if cantidad_vida_perdida_contador > cantidad_vida_debe_perder_boss:
		ataque_salto_disponible = true
		ejecutando_ataque_salto = true
		cantidad_vida_perdida_contador = 0
func ataque_en_salto() -> void:
	pass
