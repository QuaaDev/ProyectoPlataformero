extends Area2D
class_name impulso_node
@onready var color_rect: ColorRect = $ColorRect
var mouse_sobre_mi : bool = false##Bandera para si el mouse esta sobre el area2d
var impulso_aplicado : bool = false##Bandera para cuando ya se aplico el impulso de la habilidad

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

func _physics_process(_delta: float) -> void:
	#Si el player esta en el piso y se aplico impulso
	if FuncionesMiscelaneas.player.is_on_floor() and impulso_aplicado:
		#Resetea la bandera impulso
		player_on_floor()
func _input(event: InputEvent) -> void:
	#Si el mouse esta en el area2d, se presiona click derecho y nunca se aplico impulso
	if event.is_action_pressed("click_derecho") and mouse_sobre_mi and not impulso_aplicado:
		FuncionesMiscelaneas.player.mouse_interactua_impulso(self)
		print("IMPULSO!!")
		impulso_aplicado = true
		color_rect.color = Color(0.0, 1.0, 1.0, 1.0)
		get_viewport().set_input_as_handled()##Quema el input para que no lo utilice otro codigo



func player_on_floor() -> void:
	print("ON FLOOOR")
	impulso_aplicado = false
	if mouse_sobre_mi:
		_on_mouse_entered()
	else:
		_on_mouse_exited()
