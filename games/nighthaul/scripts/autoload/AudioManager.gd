extends Node
## AudioManager — lecture centralisée musique + SFX (pool de players).
## Place tes fichiers dans res://assets/audio/. Respecte GameManager.settings.

const SFX_POOL := 8

var _music_player: AudioStreamPlayer
var _sfx_players: Array[AudioStreamPlayer] = []


func _ready() -> void:
	_music_player = AudioStreamPlayer.new()
	add_child(_music_player)
	for i in SFX_POOL:
		var p := AudioStreamPlayer.new()
		add_child(p)
		_sfx_players.append(p)


func play_music(stream: AudioStream, loop := true) -> void:
	if not GameManager.settings.get("music", true):
		return
	if stream is AudioStreamOggVorbis:
		(stream as AudioStreamOggVorbis).loop = loop
	_music_player.stream = stream
	_music_player.play()


func stop_music() -> void:
	_music_player.stop()


func play_sfx(stream: AudioStream) -> void:
	if not GameManager.settings.get("sfx", true):
		return
	for p in _sfx_players:
		if not p.playing:
			p.stream = stream
			p.play()
			return
