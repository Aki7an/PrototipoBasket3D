@tool
extends Node3D

const COURT_HALF_LENGTH := 7.0
const FLOOR_TOP_Y := 0.1
const HOOP_TARGET_HEIGHT := 4.5

@export var floor_color: Color = Color(0.2, 0.6, 0.2, 1.0):
	set(value):
		floor_color = value
		_update_floor_color()

@onready var _hoop_mesh: MeshInstance3D = $BasketballHoop


func _ready() -> void:
	_update_floor_color()
	_fit_basketball_hoop()


func _update_floor_color() -> void:
	if not is_inside_tree():
		return

	var mesh := get_node_or_null("Floor/MeshInstance3D") as MeshInstance3D
	if mesh == null:
		return

	var material := mesh.material_override as StandardMaterial3D
	if material == null:
		material = StandardMaterial3D.new()
		mesh.material_override = material

	material.albedo_color = floor_color


func _fit_basketball_hoop() -> void:
	if _hoop_mesh == null or _hoop_mesh.mesh == null:
		return

	var aabb := _hoop_mesh.mesh.get_aabb()
	if aabb.size == Vector3.ZERO:
		return

	var scale_factor := HOOP_TARGET_HEIGHT / aabb.size.y
	_hoop_mesh.scale = Vector3.ONE * scale_factor

	var center := aabb.get_center()
	_hoop_mesh.position = Vector3(
		-center.x * scale_factor,
		FLOOR_TOP_Y - aabb.position.y * scale_factor,
		-COURT_HALF_LENGTH - center.z * scale_factor
	)
