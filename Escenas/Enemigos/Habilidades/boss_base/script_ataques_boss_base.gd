extends Node

var nodo_boss : base_enemy
#---------Recursos Habilidades-----------------
@onready var proyectil_pegajoso: habilidad_base = $"../HabilidadesCarpet/proyectil_pegajoso"
#-------explosion--------------
@onready var habilidad_explosion: habilidad_base = $"../HabilidadesCarpet/habilidad_explosion"
var animacion_explosion : float = 0
var correr_animacion_explosion := false
var parpadeo_blanco := true
var color_original := Color(0.0, 1.0, 0.0)
#-------explosion--------------
#---------Recursos Habilidades------------------
func _ready() -> void:
	print("wazaa")

func _process(delta: float) -> void:
	if correr_animacion_explosion:
		animacion_explosion += delta
		if animacion_explosion < 3.0:
			if parpadeo_blanco:#Si hay que aumentar alfa
				nodo_boss.modulate += Color(0.0, 0.05, 0.0, 0.0)#Aumenta alfa
				if nodo_boss.modulate.g >= 1.0:#Si llega el limite, deja de aumentarlo
					parpadeo_blanco = false
			else:
				nodo_boss.modulate -= Color(0.0, 0.05, 0.0, 0.0)#Disminuye alfa
				if nodo_boss.modulate.g <= 0:#Si llega al limite, deja de disminuirlo
					parpadeo_blanco = true
		else:
			correr_animacion_explosion = false
			animacion_explosion = 0
			nodo_boss.modulate = color_original

func spawnear_proyectil_pegajoso(impulso : Vector2) -> void:
	var cargar_escena = load(proyectil_pegajoso.escena_a_invocar)
	var nuevo_proyectil : proyectil_pegajoso_class = cargar_escena.instantiate()#instancia la hab
	nuevo_proyectil.global_position = nodo_boss.global_position#Lo coloca en la posicion
	get_parent().add_child(nuevo_proyectil)#Lo agrega al scene tree
	nuevo_proyectil.apply_impulse(impulso)#Le aplica impulso

func procesar_habilidades() -> void: ##Procesa las habilidades personalizadas.
	if !(proyectil_pegajoso.get_habilidad_en_enfriamiento()):
		#Verifica si paso el tiempo necesario para volver a usar la habilidad
		var player_position_x = nodo_boss.player_objetivo.global_position.x
		if abs(nodo_boss.global_position.x - player_position_x)<200:#Mide la distancia entre self y player
			print("Casteo habilidad!!")
			spawnear_proyectil_pegajoso(Vector2(400,-750))
			spawnear_proyectil_pegajoso(Vector2(150,-750))
			spawnear_proyectil_pegajoso(Vector2(-150,-750))
			spawnear_proyectil_pegajoso(Vector2(-400,-750))
			proyectil_pegajoso.lanzar_habilidad()
			get_parent().castear_habilidad(proyectil_pegajoso)
	if !(habilidad_explosion.get_habilidad_en_enfriamiento()) and proyectil_pegajoso.get_se_puede_encadenar_habilidad():
		print("Casteo explosion!!!")
		var cargar_escena = load(habilidad_explosion.escena_a_invocar)
		var nueva_explosion = cargar_escena.instantiate()
		nueva_explosion.global_position = nodo_boss.global_position
		nodo_boss.get_parent().add_child(nueva_explosion)
		habilidad_explosion.lanzar_habilidad()
		get_parent().castear_habilidad(habilidad_explosion)
		correr_animacion_explosion = true
		nodo_boss.modulate = Color(1.0, 1.0, 0.678, 1.0)
