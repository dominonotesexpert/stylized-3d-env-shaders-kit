extends Node3D
## Dynamic weather & sun cycle wrapper for clayjohn/godot-volumetric-cloud-demo.
## Cycles smoothly from bright midday cumulus -> overcast storm -> golden sunset.
## Controls: Space = pause/resume.

@export var cycle_duration_sec: float = 16.0

var elapsed: float = 0.0
var paused: bool = false
var cam: Camera3D = null
var sun: DirectionalLight3D = null
var mat: ShaderMaterial = null


func _ready() -> void:
	var packed: PackedScene = load("res://Main.tscn") as PackedScene
	if packed == null:
		push_error("Could not load res://Main.tscn")
		return
	var scene_root: Node = packed.instantiate()
	add_child(scene_root)
	cam = scene_root.get_node_or_null("Camera3D") as Camera3D
	sun = scene_root.get_node_or_null("DirectionalLight3D") as DirectionalLight3D
	var world_env: WorldEnvironment = scene_root.get_node_or_null("WorldEnvironment") as WorldEnvironment
	if world_env != null and world_env.environment != null and world_env.environment.sky != null:
		mat = world_env.environment.sky.sky_material as ShaderMaterial
	if mat != null:
		mat.set_shader_parameter("wind_speed", 7.5)
		mat.set_shader_parameter("wind_direction", Vector2(1.0, 0.35))
		mat.set_shader_parameter("_density", 0.06)
	if cam != null:
		cam.current = true
		cam.fov = 68.0


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey:
		var key_event: InputEventKey = event as InputEventKey
		if key_event.pressed and not key_event.echo and key_event.keycode == KEY_SPACE:
			paused = not paused


func _process(delta: float) -> void:
	if not paused:
		elapsed += delta
	var p: float = fposmod(elapsed / maxf(cycle_duration_sec, 1.0), 1.0)
	var wave: float = 0.5 - 0.5 * cos(TAU * p)
	if cam != null:
		cam.rotation = Vector3(
			lerpf(0.22, 0.44, sin(p * PI)),
			lerpf(-0.55, 0.55, wave),
			0.0
		)
	if sun != null:
		sun.rotation = Vector3(
			deg_to_rad(lerpf(-46.0, -7.0, wave)),
			deg_to_rad(lerpf(-20.0, 22.0, wave)),
			0.0
		)
	if mat != null:
		mat.set_shader_parameter("cloud_coverage", lerpf(0.24, 0.56, sin(p * PI * 0.85)))
		mat.set_shader_parameter("_time_offset", elapsed * 24.0)
