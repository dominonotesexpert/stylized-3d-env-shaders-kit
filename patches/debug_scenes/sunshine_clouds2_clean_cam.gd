extends Camera3D
## Clean cloud-canyon camera for Bonkahe/SunshineClouds2 ExampleScene.
## Automatically hides the default debug white MeshInstance3D cube and
## glides beneath/through the volumetric cloud formations while sweeping sunlight.
## Controls: Space = pause/resume flythrough.

@export var loop_duration_sec: float = 16.0

var elapsed: float = 0.0
var paused: bool = false
var sun: DirectionalLight3D = null


func _ready() -> void:
	current = true
	fov = 70.0
	sun = get_parent().get_node_or_null("DirectionalLight3D") as DirectionalLight3D
	for child: Node in get_parent().get_children():
		if child is MeshInstance3D:
			(child as MeshInstance3D).visible = false


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey:
		var key_event: InputEventKey = event as InputEventKey
		if key_event.pressed and not key_event.echo and key_event.keycode == KEY_SPACE:
			paused = not paused


func _process(delta: float) -> void:
	if not paused:
		elapsed += delta
	var p: float = fposmod(elapsed / maxf(loop_duration_sec, 1.0), 1.0)
	var wave: float = 0.5 - 0.5 * cos(TAU * p)
	position = Vector3(
		lerpf(2200.0, 6800.0, wave),
		lerpf(3200.0, 5600.0, wave),
		lerpf(-26000.0, -37500.0, wave)
	)
	rotation = Vector3(
		deg_to_rad(lerpf(14.0, 22.0, sin(p * PI))),
		deg_to_rad(lerpf(-28.0, 18.0, wave)),
		0.0
	)
	if sun != null:
		sun.rotation = Vector3(
			deg_to_rad(lerpf(-26.0, -4.5, wave)),
			deg_to_rad(lerpf(-45.0, 10.0, wave)),
			0.0
		)
