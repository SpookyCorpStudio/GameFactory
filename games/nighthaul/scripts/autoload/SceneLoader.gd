extends Node
## SceneLoader — changement de scène avec fondu au noir.
## Usage : SceneLoader.change_scene("res://scenes/Niveau1.tscn")

var _fade: ColorRect
var _layer: CanvasLayer


func _ready() -> void:
	_layer = CanvasLayer.new()
	_layer.layer = 100
	add_child(_layer)
	_fade = ColorRect.new()
	_fade.color = Color(0, 0, 0, 0)
	_fade.set_anchors_preset(Control.PRESET_FULL_RECT)
	_fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_layer.add_child(_fade)


func change_scene(path: String, fade_time := 0.3) -> void:
	var t1 := create_tween()
	t1.tween_property(_fade, "color:a", 1.0, fade_time)
	await t1.finished
	get_tree().change_scene_to_file(path)
	var t2 := create_tween()
	t2.tween_property(_fade, "color:a", 0.0, fade_time)
