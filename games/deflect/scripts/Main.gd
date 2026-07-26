extends Node2D
## DEFLECT — protège le cœur : fais tourner ton bouclier pour dévier les projectiles.
## Twist : un projectile dévié repart vers l'extérieur et détruit ceux qu'il croise (combos en chaîne).
## Contrôles : souris / tactile = vise le bouclier · ←→ ou A/D = rotation · Clic/Espace = (re)jouer.

# ----------------------------------------------------------------- CONFIG
const CORE_RADIUS := 26.0
const SHIELD_RADIUS := 64.0
const SHIELD_ARC := 1.1               # largeur de l'arc (radians)
const SHIELD_THICKNESS := 10.0
const SHIELD_FOLLOW := 9.0            # vitesse de suivi souris (lerp)
const SHIELD_KEY_SPEED := 4.5         # rotation clavier (rad/s)
const PROJ_RADIUS := 8.0
const START_SPAWN := 1.10
const MIN_SPAWN := 0.32
const START_SPEED := 90.0
const MAX_SPEED := 235.0
const RAMP_TIME := 75.0               # secondes pour atteindre la difficulté max
const START_LIVES := 3

# ----------------------------------------------------------------- STATE
enum St { MENU, PLAYING, OVER }
var state: int = St.MENU
var center := Vector2.ZERO
var shield_angle := 0.0
var projectiles: Array = []           # {pos:Vector2, dir:Vector2, reflected:bool, mul:float}
var score := 0
var combo := 0
var best_combo := 0
var lives := START_LIVES
var spawn_timer := 0.0
var elapsed := 0.0
var shake := 0.0
var invuln := 0.0

var hud: CanvasLayer
var lbl_hud: Label
var lbl_center: Label

# ----------------------------------------------------------------- LIFECYCLE
func _ready() -> void:
	center = get_viewport_rect().size * 0.5
	_build_hud()
	_show_menu()
	# Démarrage auto pour les tests headless/CI : godot --headless ... -- --autostart
	if OS.get_cmdline_user_args().has("--autostart"):
		_start()


func _build_hud() -> void:
	hud = CanvasLayer.new()
	add_child(hud)
	lbl_hud = Label.new()
	lbl_hud.position = Vector2(14, 10)
	lbl_hud.add_theme_font_size_override("font_size", 16)
	hud.add_child(lbl_hud)
	lbl_center = Label.new()
	lbl_center.set_anchors_preset(Control.PRESET_FULL_RECT)
	lbl_center.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl_center.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lbl_center.add_theme_font_size_override("font_size", 18)
	hud.add_child(lbl_center)


# ----------------------------------------------------------------- FLOW
func _show_menu() -> void:
	state = St.MENU
	projectiles.clear()
	lbl_hud.text = ""
	lbl_center.text = "DEFLECT\n\nProtège le cœur. Fais tourner ton bouclier\npour dévier les projectiles.\nUn projectile dévié détruit les autres (combo en chaîne).\n\nSouris / tactile · ←→ ou A/D\n\n[ Clic ou Espace pour jouer ]"
	queue_redraw()


func _start() -> void:
	state = St.PLAYING
	projectiles.clear()
	score = 0
	combo = 0
	best_combo = 0
	lives = START_LIVES
	spawn_timer = 0.0
	elapsed = 0.0
	shake = 0.0
	invuln = 0.0
	GameManager.reset_score()
	lbl_center.text = ""


func _game_over() -> void:
	state = St.OVER
	best_combo = max(best_combo, combo)
	GameManager.score = score
	if score > GameManager.high_score:
		GameManager.high_score = score
	GameManager.save_game()
	lbl_center.text = "PERDU\n\nScore : %d   (record : %d)\nMeilleur combo : x%d\n\n[ Clic ou Espace pour rejouer ]" % [score, GameManager.high_score, best_combo]


func _press() -> void:
	if state != St.PLAYING:
		_start()


# ----------------------------------------------------------------- INPUT
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_press()
	elif event is InputEventScreenTouch and event.pressed:
		_press()
	elif event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SPACE or event.keycode == KEY_ENTER:
			_press()


# ----------------------------------------------------------------- UPDATE
func _process(delta: float) -> void:
	if state != St.PLAYING:
		queue_redraw()
		return

	elapsed += delta
	var diff := clampf(elapsed / RAMP_TIME, 0.0, 1.0)

	# --- viser le bouclier ---
	var kdir := 0.0
	if Input.is_key_pressed(KEY_LEFT) or Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_Q):
		kdir -= 1.0
	if Input.is_key_pressed(KEY_RIGHT) or Input.is_key_pressed(KEY_D):
		kdir += 1.0
	if kdir != 0.0:
		shield_angle = wrapf(shield_angle + kdir * SHIELD_KEY_SPEED * delta, -PI, PI)
	else:
		var mp := get_global_mouse_position()
		if mp.distance_to(center) > 1.0:
			var target := (mp - center).angle()
			shield_angle = lerp_angle(shield_angle, target, clampf(SHIELD_FOLLOW * delta, 0.0, 1.0))

	# --- apparition ---
	spawn_timer -= delta
	if spawn_timer <= 0.0:
		spawn_timer = lerpf(START_SPAWN, MIN_SPAWN, diff)
		_spawn()

	# --- déplacement + collisions ---
	_update_projectiles(delta, lerpf(START_SPEED, MAX_SPEED, diff))

	# --- timers ---
	if invuln > 0.0:
		invuln -= delta
	if shake > 0.0:
		shake = maxf(0.0, shake - delta * 2.5)

	_update_hud()
	queue_redraw()


func _spawn() -> void:
	var ang := randf() * TAU
	var pos := center + Vector2.RIGHT.rotated(ang) * 330.0
	projectiles.append({
		"pos": pos,
		"dir": (center - pos).normalized(),
		"reflected": false,
		"mul": randf_range(0.9, 1.15),
	})


func _update_projectiles(delta: float, base_speed: float) -> void:
	var to_remove: Array = []

	for p in projectiles:
		if p["reflected"]:
			p["pos"] += p["dir"] * base_speed * 1.5 * delta
			if p["pos"].distance_to(center) > 360.0:
				to_remove.append(p)
			continue

		p["pos"] += p["dir"] * base_speed * p["mul"] * delta
		var ppos: Vector2 = p["pos"]
		var d := ppos.distance_to(center)

		# déviation par le bouclier ?
		if d <= SHIELD_RADIUS + PROJ_RADIUS and d >= SHIELD_RADIUS - SHIELD_THICKNESS - PROJ_RADIUS:
			var pang := (ppos - center).angle()
			if absf(angle_difference(shield_angle, pang)) <= SHIELD_ARC * 0.5:
				_deflect(p)
				continue

		# touche le cœur ?
		if d <= CORE_RADIUS + PROJ_RADIUS:
			to_remove.append(p)
			_core_hit()

	# chaîne : un projectile dévié détruit les projectiles entrants qu'il croise
	for r in projectiles:
		if not r["reflected"]:
			continue
		for q in projectiles:
			if q["reflected"] or to_remove.has(q):
				continue
			if r["pos"].distance_to(q["pos"]) <= PROJ_RADIUS * 2.4:
				to_remove.append(q)
				combo += 1
				best_combo = max(best_combo, combo)
				score += 5 * combo
				shake = maxf(shake, 0.2)

	for p in to_remove:
		projectiles.erase(p)


func _deflect(p: Dictionary) -> void:
	p["reflected"] = true
	p["dir"] = (p["pos"] - center).normalized()
	combo += 1
	best_combo = max(best_combo, combo)
	score += 10 * combo
	shake = maxf(shake, 0.28)


func _core_hit() -> void:
	if invuln > 0.0:
		return
	combo = 0
	lives -= 1
	invuln = 1.0
	shake = 0.6
	if lives <= 0:
		_game_over()


func _update_hud() -> void:
	lbl_hud.text = "Score : %d     Combo : x%d     Vies : %d" % [score, combo, max(lives, 0)]


# ----------------------------------------------------------------- RENDER
func _draw() -> void:
	var size := get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.05, 0.05, 0.09))

	var off := Vector2.ZERO
	if shake > 0.0:
		off = Vector2(randf_range(-1.0, 1.0), randf_range(-1.0, 1.0)) * shake * 6.0
	var c := center + off

	# cœur (clignote rouge pendant l'invulnérabilité)
	var core_col := Color(0.29, 0.84, 1.0)
	if invuln > 0.0 and fmod(invuln, 0.2) < 0.1:
		core_col = Color(1.0, 0.4, 0.4)
	draw_circle(c, CORE_RADIUS, core_col)

	# bouclier
	draw_arc(c, SHIELD_RADIUS, shield_angle - SHIELD_ARC * 0.5, shield_angle + SHIELD_ARC * 0.5, 24, Color(1.0, 0.82, 0.29), SHIELD_THICKNESS, true)

	# projectiles
	for p in projectiles:
		var col: Color = Color(0.6, 1.0, 0.6) if p["reflected"] else Color(1.0, 0.55, 0.3)
		draw_circle(p["pos"] + off, PROJ_RADIUS, col)
