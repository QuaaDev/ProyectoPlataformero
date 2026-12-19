extends StateBase
class_name StateBaseEnemy

var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")
var dir : Vector2##Direccion a la que se encuentra player
@export var velocidad_horizontal : float
@export var ref_habilidad : Array[habilidad_base]
@export var friccion_horizontal_multiplicador : float
@export var velocidad_vertical : float
@export var animation : AnimatedSprite2D##Referencia a las animaciones del enemigo
func get_distancia_entre_yo_player() -> float:##Obtiene la distancia entre el player y el enemigo
	return abs(abs(entidad_hostil.player_objetivo.global_position.x)-abs(entidad_hostil.global_position.x))
func actualizar_dir() -> void:
	#Si no funciona verificar que haya un tilemap configurado con navegacion!
	dir = entidad_hostil.obtener_dir()
func aplicar_gravedad(delta : float) -> void:#Le aplica gravedad al player
	entidad_hostil.velocity.y += gravedad * delta
func aplicar_friccion(velocity : float) -> float:
	return velocity * friccion_horizontal_multiplicador
func aplicar_movimiento_horizontal_basico(dir_local : float, fuerza : float) -> void:##Recibe la direccion a la que va y la fuerza, se la aplica a velocity.x
	entidad_hostil.velocity.x = fuerza * dir_local
