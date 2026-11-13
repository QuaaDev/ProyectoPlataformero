class_name SpiderLeg
extends Line2D
##By: Claude
## Pata de araña con IK (FABRIK) sobre un Line2D.
## - El origen del nodo (position) es la base de la pata (el "hombro").
## - Cada segmento mantiene SIEMPRE su largo exacto.
## - Se controla desde código con set_target_global() o set_target_local().

## Largo de cada segmento. Cantidad de elementos = cantidad de segmentos.
@export var segment_lengths: PackedFloat32Array = PackedFloat32Array([60.0, 80.0, 70.0]):
	set(value):
		segment_lengths = value
		if is_node_ready():
			_build_chain()

## 1.0 o -1.0: hacia qué lado se dobla la rodilla respecto a la línea base->punta.
@export_enum("Arriba/Izquierda:-1", "Abajo/Derecha:1") var bend_direction: int = -1

## Iteraciones máximas de FABRIK por llamada a solve().
@export_range(1, 50) var iterations: int = 12

## Distancia (px) a la que se considera alcanzado el objetivo.
@export var tolerance: float = 0.25

var _joints: PackedVector2Array = PackedVector2Array()
var _total_length: float = 0.0
var _target: Vector2 = Vector2.ZERO # en coordenadas locales


func _ready() -> void:
	_build_chain()


func _build_chain() -> void:
	_total_length = 0.0
	for l in segment_lengths:
		_total_length += l

	# Pose inicial: cadena ligeramente doblada para que el lado del doblez esté definido.
	_joints = PackedVector2Array()
	_joints.append(Vector2.ZERO)
	var pos := Vector2.ZERO
	for i in segment_lengths.size():
		pos += Vector2.RIGHT.rotated(bend_direction * 0.3 * i) * segment_lengths[i]
		_joints.append(pos)
	_target = _joints[_joints.size() - 1]
	_apply_constant_lengths_forward()
	points = _joints


# ---------- API pública ----------

func set_target_global(world_pos: Vector2) -> void:
	set_target_local(to_local(world_pos))


func set_target_local(local_pos: Vector2) -> void:
	_target = local_pos
	solve()


func get_tip_global() -> Vector2:
	return to_global(_joints[_joints.size() - 1])


func get_joint_global(index: int) -> Vector2:
	return to_global(_joints[index])


func get_reach() -> float:
	return _total_length


## Devuelve el mayor error de largo entre segmentos (útil para depurar; debe ser ~0).
func max_length_error() -> float:
	var err := 0.0
	for i in segment_lengths.size():
		err = maxf(err, absf(_joints[i].distance_to(_joints[i + 1]) - segment_lengths[i]))
	return err


# ---------- Solver ----------

func solve() -> void:
	var n := _joints.size()
	if n < 2:
		return

	var root := Vector2.ZERO
	var to_target := _target - root
	var dist := to_target.length()

	if dist >= _total_length - 0.001:
		# Fuera de alcance (o justo en el límite): pata estirada hacia el objetivo.
		var dir := to_target / dist if dist > 0.0001 else Vector2.RIGHT
		for i in range(1, n):
			_joints[i] = _joints[i - 1] + dir * segment_lengths[i - 1]
	else:
		for _it in iterations:
			# Pasada hacia atrás: la punta va al objetivo.
			_joints[n - 1] = _target
			for i in range(n - 2, -1, -1):
				_joints[i] = _joints[i + 1] + _safe_dir(_joints[i], _joints[i + 1], i) * segment_lengths[i]
			# Pasada hacia adelante: la base vuelve a su sitio.
			_apply_constant_lengths_forward()
			if _joints[n - 1].distance_to(_target) <= tolerance:
				break
		_enforce_bend_side()

	points = _joints


## Reconstruye de base a punta fijando la base en el origen. Deja los largos exactos.
func _apply_constant_lengths_forward() -> void:
	_joints[0] = Vector2.ZERO
	for i in range(1, _joints.size()):
		_joints[i] = _joints[i - 1] + _safe_dir(_joints[i], _joints[i - 1], i) * segment_lengths[i - 1]


## Dirección normalizada que va de 'to_pt' hacia 'from_pt'.
## Si ambos puntos coinciden devuelve RIGHT para evitar vectores nulos.
func _safe_dir(from_pt: Vector2, to_pt: Vector2, _i: int) -> Vector2:
	var d := from_pt - to_pt
	if d.length_squared() < 0.000001:
		return Vector2.RIGHT
	return d.normalized()


## Si la cadena quedó doblada hacia el lado equivocado, refleja las articulaciones
## intermedias sobre la línea base->punta. Una reflexión conserva todas las distancias,
## así que los largos siguen intactos.
func _enforce_bend_side() -> void:
	var n := _joints.size()
	if n < 3:
		return
	var a := _joints[0]
	var b := _joints[n - 1]
	var line := b - a
	if line.length_squared() < 0.000001:
		return
	var line_dir := line.normalized()

	var side_sum := 0.0
	for i in range(1, n - 1):
		side_sum += line_dir.cross(_joints[i] - a)

	if side_sum * bend_direction < 0.0:
		for i in range(1, n - 1):
			var rel := _joints[i] - a
			var along := line_dir * rel.dot(line_dir)
			var perp := rel - along
			_joints[i] = a + along - perp
