extends Control
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var kuadrat_button: TouchScreenButton = $HBoxContainer/KuadratButtonContainer/KuadratButton
@onready var fibo_button: TouchScreenButton = $HBoxContainer/FiboButtonContainer/FiboButton

func _ready() -> void:
	kuadrat_button.pressed.connect(_on_kuadrat_button_pressed)
	fibo_button.pressed.connect(_on_fibo_button_pressed)
	animation_player.play("in")
	
func _on_kuadrat_button_pressed() -> void:
	animation_player.play("out")
	await animation_player.animation_finished
	SceneManager.pilihan_data = "deret_kuadrat"
	get_tree().change_scene_to_file(SceneManager.Scenes_path["simulasi_scene"])
	
func _on_fibo_button_pressed() -> void:
	animation_player.play("out")
	await animation_player.animation_finished
	SceneManager.pilihan_data = "deret_fibonacci"
	get_tree().change_scene_to_file(SceneManager.Scenes_path["simulasi_scene"])
	
