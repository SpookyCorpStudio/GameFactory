extends CharacterBody3D
## NIGHTHAUL — contrôleur première personne + lampe torche.
## Souris = regarder · ZQSD/WASD = bouger · Shift = courir · F = lampe · Échap = libérer la souris.

const WALK := 3.2
const SPRINT := 5.4
const MOUSE_SENS := 0.0022
const GRAVITY := 14.0

var cam: Camera3D
var flashlight: SpotLight3D
var pitch := 0.0


func _ready() -> void:
	var col := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	shape.height = 1.8
	shape.radius = 0.35
	col.shape = shape
	col.position = Vector3(0, 0.9, 0)
	add_child(col)

	cam = Camera3D.new()
	cam.position = Vector3(0, 1.6, 0)
	cam.fov = 75.0
	add_child(cam)

	flashlight = SpotLight3D.new()
	flashlight.light_energy = 7.0
	flashlight.light_color = Color(1.0, 0.96, 0.86)
	flashlight.spot_range = 26.0
	flashlight.spot_angle = 27.0
	flashlight.spot_angle_attenuation = 1.2
	flashlight.spot_attenuation = 0.45
	flashlight.shadow_enabled = true
	cam.add_child(flashlight)

	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * MOUSE_SENS)
		pitch = clampf(pitch - event.relative.y * MOUSE_SENS, -1.4, 1.4)
		cam.rotation.x = pitch
	elif event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_F:
			flashlight.visible = not flashlight.visible
		elif event.keycode == KEY_ESCAPE:
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			else:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		velocity.y = 0.0

	var ix := 0.0
	var iz := 0.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_Z):
		iz -= 1.0
	if Input.is_key_pressed(KEY_S):
		iz += 1.0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_Q):
		ix -= 1.0
	if Input.is_key_pressed(KEY_D):
		ix += 1.0

	var dir := transform.basis * Vector3(ix, 0.0, iz)
	dir.y = 0.0
	dir = dir.normalized()
	var spd := SPRINT if Input.is_key_pressed(KEY_SHIFT) else WALK
	velocity.x = dir.x * spd
	velocity.z = dir.z * spd
	move_and_slide()
