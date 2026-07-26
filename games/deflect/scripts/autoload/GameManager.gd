extends Node
## GameManager — état global du jeu + sauvegarde JSON.
## Autoload (singleton) : accessible partout via `GameManager`.

signal score_changed(new_score: int)

const SAVE_PATH := "user://save.json"

var score: int = 0:
	set(value):
		score = value
		score_changed.emit(score)

var high_score: int = 0
var settings := {"music": true, "sfx": true}


func _ready() -> void:
	load_game()


func add_score(amount: int) -> void:
	score += amount
	if score > high_score:
		high_score = score


func reset_score() -> void:
	score = 0


func save_game() -> void:
	var data := {"high_score": high_score, "settings": settings}
	var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(data))
		f.close()


func load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var f := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not f:
		return
	var parsed: Variant = JSON.parse_string(f.get_as_text())
	f.close()
	if typeof(parsed) == TYPE_DICTIONARY:
		high_score = int(parsed.get("high_score", 0))
		settings = parsed.get("settings", settings)
