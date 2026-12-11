extends Node

var click_sound: AudioStream = preload("res://Assets/SFX/Cassette Tape - Sound Effect-[AudioTrimmer (mp3cut.net).wav")

var _player: AudioStreamPlayer

func _ready() -> void:
	_player = AudioStreamPlayer.new()
	_player.bus = "Master"
	add_child(_player)
	
	get_tree().node_added.connect(_on_node_added)
	await get_tree().process_frame
	_hubungkan_semua_tombol()
	
func _hubungkan_semua_tombol():
	var semua_node = get_tree().root.find_children("*", "", true, false)
	for node in semua_node:
		_on_node_added(node)
	
func _on_node_added(node: Node):
	if node is BaseButton or node is TouchScreenButton:
		if not node.pressed.is_connected(_mainkan_suara.bind(click_sound)):
			node.pressed.connect(_mainkan_suara.bind(click_sound))
			
func _mainkan_suara(suara: AudioStream):
	_player.stream = suara
	if _player.playing:
		_player.stop()
	_player.play()
