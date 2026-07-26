extends SceneTree
## Smoke-test headless : vérifie que la scène principale se charge et s'instancie.
## Lancer : godot --headless --script res://tests/smoke_test.gd
## Sert de porte qualité de base dans le pipeline (avant publication).

func _init() -> void:
	var scene: PackedScene = load("res://scenes/Main.tscn")
	if scene == null:
		push_error("ÉCHEC : res://scenes/Main.tscn introuvable")
		quit(1)
		return
	var inst: Node = scene.instantiate()
	if inst == null:
		push_error("ÉCHEC : instanciation impossible")
		quit(1)
		return
	print("OK : Main.tscn se charge et s'instancie sans erreur.")
	inst.free()
	quit(0)
