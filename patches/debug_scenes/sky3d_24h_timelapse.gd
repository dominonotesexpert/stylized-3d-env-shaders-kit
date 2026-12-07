extends Node3D
## Strictly-typed 24h day/night timelapse helper for TokisanGames/Sky3D.
## Note: Sky3D's project.godot treats untyped variables as parse errors;
## every variable and return type below is explicitly annotated.
## Controls: Space = pause/resume, Left/Right = scrub time of day.

@export var cycle_duration_sec: float = 24.0
@export var start_hour: float = 5.85

var elapsed: float = 0.0
var paused: bool = false
var current_hour: float = 5.85
var sky3d: Node = null
var cam: Camera3D = null


func _ready() -> void:
	cam = get_node_or_null("Camera3D") as Camera3D
	if cam != null:
		cam.current = true
		cam.fov = 70.0
	sky3d = get_parent().get_node_or_null("Sky3D")
	current_hour = start_hour
	if sky3d != null:
		sky3d.set("wind_speed", 22.0)
		sky3d.set("current_time", current_hour)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey:
		var key_event: InputEventKey = event as InputEventKey
		if key_event.pressed and not key_event.echo:
			if key_event.keycode == KEY_SPACE:
				paused = not paused
			elif key_event.keycode == KEY_RIGHT:
				current_hour = fposmod(current_hour + 1.0, 24.0)
			elif key_event.keycode == KEY_LEFT:
				current_hour = fposmod(current_hour - 1.0, 24.0)


func _process(delta: float) -> void:
	if not paused:
		elapsed += delta
		var rate: float = 24.0 / maxf(cycle_duration_sec, 1.0)
		current_hour = fposmod(current_hour + delta * rate, 24.0)

	if sky3d != null:
		sky3d.set("current_time", current_hour)

	var p: float = fposmod(elapsed / maxf(cycle_duration_sec, 1.0), 1.0)
	position = Vector3(-7.677, lerpf(4.2, 6.0, sin(p * PI)), 3.686)
	var yaw: float = lerpf(-1.62, -1.24, 0.5 - 0.5 * cos(TAU * p))
	rotation = Vector3(0.0, yaw, 0.0)
	if cam != null:
		cam.rotation = Vector3(lerpf(0.16, 0.30, sin(p * PI)), 0.0, 0.0)
