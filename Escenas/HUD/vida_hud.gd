extends Control
class_name vida_hud
@onready var _1: ColorRect = $"HBoxContainer/1"
@onready var _2: ColorRect = $"HBoxContainer/2"
@onready var _3: ColorRect = $"HBoxContainer/3"
@onready var _4: ColorRect = $"HBoxContainer/4"
@onready var _5: ColorRect = $"HBoxContainer/5"

var color_rojo = Color(1.0, 0.0, 0.0, 1.0)
var color_negro = Color()

func nueva_vida_actual_player(cantidad : int) -> void:
	print("Skill issue")
