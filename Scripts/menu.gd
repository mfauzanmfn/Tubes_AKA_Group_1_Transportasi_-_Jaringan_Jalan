extends Control

@onready var animation_player: AnimationPlayer = $AnimationPlayer
enum State {INTRO, READY, OUTRO}
var current_state: State = State.INTRO
@onready var iteratif_button: TouchScreenButton = $HBoxContainer/IteratifButtonContainer/IteratifButton
@onready var rekursif_button: TouchScreenButton = $HBoxContainer/RekursifButtonContainer/RekursifButton
@onready var exit_button: TouchScreenButton = $Exit_button_container/exit_button

@export var iteratif_button_pressed_texture: Texture2D
@export var rekursif_button_pressed_texture: Texture2D

func _ready() -> void:
	animation_player.play("button_in")
	animation_player.animation_finished.connect(_on_animation_player_animation_finished)
	iteratif_button.pressed.connect(on_button_pressed.bind(iteratif_button))
	rekursif_button.pressed.connect(on_button_pressed.bind(rekursif_button))
	exit_button.pressed.connect(_on_exit_button_pressed)
	iteratif_button.texture_pressed = iteratif_button.texture_normal
	rekursif_button.texture_pressed = rekursif_button.texture_normal
	
	

func on_button_pressed(pressed_button: TouchScreenButton):
	match current_state:
		State.INTRO:
			return
		State.READY:
			if pressed_button == iteratif_button:
				SceneManager.pilihan_algoritma = "iteratif"
			else:
				SceneManager.pilihan_algoritma = "rekursif"
			animation_player.play("button_out")
			await animation_player.animation_finished
			get_tree().change_scene_to_file(SceneManager.Scenes_path["opsi_data"])
func set_state(new_state: State):
	if current_state == new_state:
		return
	_exit_state(current_state)
	current_state = new_state
	_enter_state(new_state)
	
func _enter_state(state: State):
	match state:
		State.READY:
			iteratif_button.texture_pressed = iteratif_button_pressed_texture
			rekursif_button.texture_pressed = rekursif_button_pressed_texture
		State.OUTRO:
			iteratif_button.texture_pressed = iteratif_button.texture_normal
			rekursif_button.texture_pressed = rekursif_button.texture_normal

func _exit_state(state: State):
	match state:
		State.INTRO:
			pass
		State.READY:
			pass

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "button_in":
		set_state(State.READY)
		
func _on_exit_button_pressed() -> void:
	set_state(State.OUTRO)
	animation_player.play("button_out")
	await animation_player.animation_finished
	get_tree().change_scene_to_file(SceneManager.Scenes_path["main_menu"])
	pass
