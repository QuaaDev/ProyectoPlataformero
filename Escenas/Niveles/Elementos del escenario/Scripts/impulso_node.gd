extends Area2D
class_name impulso_node
@onready var color_rect: ColorRect = $ColorRect
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


var mouse_sobre_mi : bool = false##Bandera para si el mouse esta sobre el area2d
var impulso_aplicado : bool = false##Bandera para cuando ya se aplico el impulso de la habilidad
var dentro_area_player : bool = false ##Bandera que verifica si el area de impulso de player esta a rango o no de este objeto
func _on_mouse_entered() -> void:
	if impulso_aplicado: 
		color_rect.color = Color(0.0, 1.0, 1.0, 1.0)
	else:
		color_rect.color = Color(1.0, 0.0, 0.0, 1.0)
	mouse_sobre_mi = true


func _on_mouse_exited() -> void:
	if impulso_aplicado:
		color_rect.color = Color(0.0, 1.0, 1.0, 1.0)
	else:
		color_rect.color = Color(1.0, 1.0, 1.0, 1.0)
	mouse_sobre_mi = false

var omitir_un_frame : bool = false##Se omite un frame para que no se solape el on_floor con el frame de aplicar impulso
func _physics_process(_delta: float) -> void:
	#Si el player esta en el piso y se aplico impulso
	if not omitir_un_frame:
		if FuncionesMiscelaneas.player.is_on_floor() and impulso_aplicado:
			#Resetea la bandera impulso
			player_on_floor()
	else:
		omitir_un_frame = false
func _input(event: InputEvent) -> void:
	#Si el mouse esta en el area2d, se presiona click derecho y nunca se aplico impulso
	if event.is_action_pressed("click_derecho") and mouse_sobre_mi and not impulso_aplicado:
		if dentro_area_player:
			if FuncionesMiscelaneas.player.mouse_interactua_impulso(self):
				#Ejecuta el evento de impulso en el estado actual. Si el estado devuelve false, se cancela
				#el evento. Si devuelve true, se ejecuta el evento
				omitir_un_frame = true #Omite un frame en el physicsprocess para evitar que salte on_floor
				impulso_aplicado = true
				color_rect.color = Color(0.0, 1.0, 1.0, 1.0)
				get_viewport().set_input_as_handled()##Quema el input para que no lo utilice otro codigo
			else:
				print("Devolvio false la funcion, cancelando impulso")
				pass
		else:
			print("Nodo impulso fuera del area player")

func play_end_impulso(grados : float) -> void:
	var desfase_grados : float = -90#Ajuste para que se sincronice el asset con los grados
	animated_sprite_2d.rotation = grados + deg_to_rad(desfase_grados)#Junta todo
	animated_sprite_2d.play()#Reproduce la animacion

func player_on_floor() -> void:
	impulso_aplicado = false
	if mouse_sobre_mi:
		_on_mouse_entered()
	else:
		_on_mouse_exited()


func _on_area_entered(area: Area2D) -> void:
	if area is AreaActivacionImpulso:
		dentro_area_player = true


func _on_area_exited(area: Area2D) -> void:
	if area is AreaActivacionImpulso:
		dentro_area_player = false
