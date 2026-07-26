extends Node3D
## NIGHTHAUL — monde (fondation : salle sombre texturée + brouillard + ambiance + lampe).
## Construit en code ; textures CC0 (ambientCG). Loot/monstre/extraction ajoutés ensuite.

var _shoot := false
var _frame := 0

func _ready() -> void:
	_setup_environment()
	_build_level()
	_decorate()
	_spawn_player()
	_shoot = OS.get_cmdline_user_args().has("--shoot")


func _process(_delta: float) -> void:
	# Capture locale (SANS navigateur) : rend quelques frames, sauve un PNG, quitte.
	if not _shoot:
		return
	_frame += 1
	if _frame == 45:
		var img := get_viewport().get_texture().get_image()
		img.save_png("user://shot.png")
		print("SHOT_SAVED:", ProjectSettings.globalize_path("user://shot.png"))
		get_tree().quit()


# ---------------------------------------------------------------- AMBIANCE
func _setup_environment() -> void:
	var we := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.015, 0.015, 0.022)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.13, 0.15, 0.22)
	env.ambient_light_energy = 0.55
	env.fog_enabled = true
	env.fog_mode = Environment.FOG_MODE_DEPTH
	env.fog_density = 0.018
	env.fog_light_color = Color(0.03, 0.03, 0.05)
	env.fog_depth_begin = 4.0
	env.fog_depth_end = 32.0
	we.environment = env
	add_child(we)


# ---------------------------------------------------------------- MATÉRIAUX
func _concrete(tint := Color(1, 1, 1), scale := 2.0) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = tint
	m.albedo_texture = load("res://assets/textures/concrete_color.jpg")
	m.normal_enabled = true
	m.normal_texture = load("res://assets/textures/concrete_normal.jpg")
	m.roughness_texture = load("res://assets/textures/concrete_rough.jpg")
	m.uv1_scale = Vector3(scale, scale, scale)
	return m


func _box(size: Vector3, pos: Vector3, mat: Material) -> void:
	var b := CSGBox3D.new()
	b.size = size
	b.position = pos
	b.material = mat
	b.use_collision = true
	add_child(b)


# ---------------------------------------------------------------- NIVEAU (salle longue)
func _build_level() -> void:
	var W := 14.0
	var D := 30.0
	var H := 4.0
	var floor_mat := _concrete(Color(0.55, 0.55, 0.58), 4.0)
	var wall_mat := _concrete(Color(0.4, 0.4, 0.45), 3.0)
	var ceil_mat := _concrete(Color(0.28, 0.28, 0.32), 4.0)
	_box(Vector3(W, 0.4, D), Vector3(0, -0.2, 0), floor_mat)
	_box(Vector3(W, 0.4, D), Vector3(0, H, 0), ceil_mat)
	_box(Vector3(0.4, H, D), Vector3(-W / 2.0, H / 2.0, 0), wall_mat)
	_box(Vector3(0.4, H, D), Vector3(W / 2.0, H / 2.0, 0), wall_mat)
	_box(Vector3(W, H, 0.4), Vector3(0, H / 2.0, -D / 2.0), wall_mat)
	_box(Vector3(W, H, 0.4), Vector3(0, H / 2.0, D / 2.0), wall_mat)
	# quelques piliers sur les côtés (sans bloquer la vue centrale)
	_box(Vector3(0.8, H, 0.8), Vector3(-5, H / 2.0, -2), wall_mat)
	_box(Vector3(0.8, H, 0.8), Vector3(5, H / 2.0, -8), wall_mat)


# ---------------------------------------------------------------- DÉCO
func _decorate() -> void:
	var crate := _concrete(Color(0.45, 0.32, 0.18), 1.0)
	_box(Vector3(1, 1, 1), Vector3(3.6, 0.5, -1), crate)
	_box(Vector3(1, 1, 1), Vector3(4.3, 0.5, -1.6), crate)
	_box(Vector3(1, 1, 1), Vector3(3.9, 1.45, -1.2), crate)
	_box(Vector3(1, 1, 1), Vector3(-4.2, 0.5, -6), crate)

	# objet de valeur (lingot qui brille) + petite lumière dessus
	var gold := StandardMaterial3D.new()
	gold.albedo_color = Color(1.0, 0.82, 0.25)
	gold.metallic = 0.9
	gold.roughness = 0.25
	gold.emission_enabled = true
	gold.emission = Color(1.0, 0.7, 0.15)
	gold.emission_energy_multiplier = 1.6
	var v := CSGBox3D.new()
	v.size = Vector3(0.7, 0.28, 0.4)
	v.position = Vector3(0, 1.15, -2)
	v.material = gold
	add_child(v)
	var glow := OmniLight3D.new()
	glow.position = Vector3(0, 1.4, -2)
	glow.light_color = Color(1.0, 0.78, 0.3)
	glow.light_energy = 1.6
	glow.omni_range = 5.0
	add_child(glow)

	# ampoule froide au plafond (pool de lumière)
	var bulb := OmniLight3D.new()
	bulb.position = Vector3(0, 3.5, -7)
	bulb.light_energy = 1.4
	bulb.light_color = Color(0.6, 0.7, 0.95)
	bulb.omni_range = 11.0
	bulb.shadow_enabled = true
	add_child(bulb)

	# faible lueur froide au fond pour rim-light la silhouette
	var back := OmniLight3D.new()
	back.position = Vector3(1.5, 2.8, -11.0)
	back.light_color = Color(0.4, 0.5, 0.8)
	back.light_energy = 0.7
	back.omni_range = 7.0
	add_child(back)

	# silhouette menaçante au fond
	var dark := StandardMaterial3D.new()
	dark.albedo_color = Color(0.015, 0.015, 0.02)
	dark.roughness = 1.0
	var body := MeshInstance3D.new()
	var cap := CapsuleMesh.new()
	cap.height = 2.4
	cap.radius = 0.45
	body.mesh = cap
	body.material_override = dark
	body.position = Vector3(1.5, 1.2, -12.5)
	add_child(body)
	for dx in [-0.13, 0.13]:
		var eye := StandardMaterial3D.new()
		eye.albedo_color = Color(1, 0, 0)
		eye.emission_enabled = true
		eye.emission = Color(1, 0.05, 0.05)
		eye.emission_energy_multiplier = 6.0
		var e := MeshInstance3D.new()
		var sm := SphereMesh.new()
		sm.radius = 0.06
		sm.height = 0.12
		e.mesh = sm
		e.material_override = eye
		e.position = Vector3(1.5 + dx, 2.0, -12.1)
		add_child(e)


# ---------------------------------------------------------------- JOUEUR
func _spawn_player() -> void:
	var p := CharacterBody3D.new()
	p.set_script(load("res://scripts/Player.gd"))
	p.position = Vector3(0, 1.0, 14)
	add_child(p)
