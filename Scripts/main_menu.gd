extends Control

@onready var start_button: TouchScreenButton = $Start_button_container/Start_Button
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: Label = $Label

func _ready() -> void:
	animation_player.play("masuk_menu")
	label.visible = true
	start_button.visible = true
	start_button.pressed.connect(_on_touch_screen_button_pressed)
	animation_player.animation_finished.connect(_on_animation_player_animation_finished)
	

func _on_touch_screen_button_pressed() -> void:
	animation_player.play("masuk_algoritma")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "masuk_algoritma":
		get_tree().change_scene_to_file(SceneManager.Scenes_path["menu_opsi"])
	
