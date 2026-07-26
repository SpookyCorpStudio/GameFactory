extends Node2D
## Main — point d'entrée du template.
## ⚠️ REMPLACE ce contenu par ton jeu. C'est juste un point de départ propre.
## Structure conseillée : _ready() init → _process(delta) boucle → _input(event) entrées.
## Framework dispo en autoload : GameManager · AudioManager · SceneLoader.

func _ready() -> void:
	_build_placeholder_ui()


func _process(_delta: float) -> void:
	pass


func _input(_event: InputEvent) -> void:
	pass


func _build_placeholder_ui() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var label := Label.new()
	label.text = "Template Godot — Usine à jeux\n\nRemplace scripts/Main.gd et scenes/Main.tscn par ton jeu.\n\nFramework disponible :\nGameManager · AudioManager · SceneLoader"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(label)
