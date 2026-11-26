extends Node2D
class_name spawn_point

@export var ID_spawn : int##ID of spawn point
@export var ID_objetive : int##ID of the spawn point tarjet
@export var scene_objetive : String##Scene to load
@export var collision_activada : bool = true
@onready var area_2d: Area2D = $Area2D
var administrador_mundo_node : administrador_mundo
@onready var sprite_2d: Sprite2D = $Sprite2D
var aplicar_scale_y := true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_2d.connect("body_entered",player_entered)
	administrador_mundo_node = FuncionesMiscelaneas.search_world_administrator(self)
	administrador_mundo_node.spawn_point_list.append(self)#Se agrega a la lista que mundo administra
	#Si no se espera ese tiempo, pueden ocurrir el siguiente error:
	#Si el portal coincide con la anterior posicion del player en el otro mapa, inmediatamente
	#tendra colision con el aunque se le aplique position = otro lugar. Es obligatorio esperar un frame
	if not collision_activada:
		self.visible = false
		self.process_mode = Node.PROCESS_MODE_DISABLED
func _process(_delta: float) -> void:
	if sprite_2d.scale.y <= -1:
		aplicar_scale_y = false
	elif sprite_2d.scale.y >= 1:
		aplicar_scale_y = true
	if aplicar_scale_y:
		sprite_2d.scale.y -= 0.2
	else:
		sprite_2d.scale.y += 0.2

func player_entered(body : Node2D)-> void:
	if body.name == "Player":
		if FuncionesMiscelaneas.has_real_overlap(body,self):
			#print(self.name,ID_objetive,ID_spawn,scene_objetive)
			administrador_mundo_node.call_deferred("load_new_level",ID_objetive,scene_objetive)
			#Espera a que termine el frame de fisica para cambiar de nivel
