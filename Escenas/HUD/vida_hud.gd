extends Control
class_name vida_hud
@warning_ignore("unused_private_class_variable")
@onready var _0: ColorRect = $"HBoxContainer/1"
@warning_ignore("unused_private_class_variable")
@onready var _1: ColorRect = $"HBoxContainer/2"
@warning_ignore("unused_private_class_variable")
@onready var _2: ColorRect = $"HBoxContainer/3"
@warning_ignore("unused_private_class_variable")
@onready var _3: ColorRect = $"HBoxContainer/4"
@warning_ignore("unused_private_class_variable")
@onready var _4: ColorRect = $"HBoxContainer/5"

var color_rojo = Color(1.0, 0.0, 0.0, 1.0)
var color_negro = Color()

func nueva_vida_actual_player(cantidad : int) -> void:
	print("Skill issue")
	for i in range(0,cantidad):#Rellena la vida restante en rojo
		get("_"+str(i)).color = color_rojo
	for i in range(cantidad,5):#Rellena la vida perdida en negro
		if !(i == -1):
			get("_"+str(i)).color = color_negro
