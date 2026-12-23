extends Node3D

const LANES = [-4.5, -1.5, 1.5, 4.5]
const SPEED = 12.0

func block(pos: Vector3, dimensions: Vector3, tint: Color) -> MeshInstance3D:
	var mesh := MeshInstance3D.new()
	var shape := BoxMesh.new()
	shape.size = dimensions
	mesh.mesh = shape
	var mat := StandardMaterial3D.new()
	mat.albedo_color = tint
	mesh.material_override = mat
	add_child(mesh)
	mesh.position = pos
	return mesh

func _ready() -> void:
	var sun := DirectionalLight3D.new()
	add_child(sun)
	sun.rotation_degrees = Vector3(-55, -30, 0)
	var camera := Camera3D.new()
	add_child(camera)
	camera.position = Vector3(0, 10, 15)
	camera.look_at(Vector3(0, 0, -12))
	camera.current = true
	block(Vector3(0, -0.3, -45), Vector3(15, 0.5, 120), Color.DIM_GRAY)
	for lane in LANES:
		for offset in [-0.65, 0.65]:
			block(Vector3(lane + offset, 0, -45), Vector3(0.12, 0.15, 120), Color.SILVER)
		for z in range(-100, 15, 2):
			block(Vector3(lane, -0.03, z), Vector3(1.9, 0.12, 0.35), Color.SADDLE_BROWN)
