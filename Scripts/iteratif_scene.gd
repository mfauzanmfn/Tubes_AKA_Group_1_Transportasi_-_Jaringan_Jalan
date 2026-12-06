extends Control

@onready var start_button: TouchScreenButton = $"Start button container/Start button"
@onready var grafik_utama: Node2D = $GrafikUtama
@onready var line_edit_a: LineEdit = $VBoxContainer/HBoxContainer/LineEdit_a
@onready var line_edit_b: LineEdit = $VBoxContainer/HBoxContainer3/LineEdit_b

var nilai_a: int
var nilai_b: int

func _ready() -> void:
	start_button.pressed.connect(_on_start_button_pressed)
	
func _on_start_button_pressed() -> void:
	var is_valid = true
	
	if line_edit_a.text.is_empty():
		shake_lineedit(line_edit_a)
		is_valid = false
	elif not line_edit_a.text.is_valid_int():
		shake_lineedit(line_edit_a)
		is_valid = false
	
	if line_edit_b.text.is_empty():
		shake_lineedit(line_edit_b)
		is_valid = false
	elif not line_edit_b.text.is_valid_int():
		shake_lineedit(line_edit_b)
		is_valid = false
	
	if not is_valid:
		return
	
	nilai_a = line_edit_a.text.to_int()
	nilai_b = line_edit_b.text.to_int()
	
	uji_grafik(nilai_a, nilai_b)
	
func shake_lineedit(line_edit: LineEdit):
	line_edit.pivot_offset = line_edit.size / 2
	var default_style = line_edit.get_theme_stylebox("normal").duplicate()
	var default_color = default_style.bg_color
	var style = default_style
	style.bg_color = Color(1, 0.3, 0.3)
	line_edit.add_theme_stylebox_override("normal", style)
	var tween = create_tween()
	var tween_color = create_tween()
	
	tween.tween_property(line_edit, "rotation_degrees", 4, 0.1)
	tween.tween_property(line_edit, "rotation_degrees", -4, 0.1)
	tween.tween_property(line_edit, "rotation_degrees", 4, 0.1)
	tween.tween_property(line_edit, "rotation_degrees", -4, 0.1)
	tween.tween_property(line_edit, "rotation_degrees", 0.0, 0.1)
	await tween.finished
	default_style.bg_color = default_color
	line_edit.add_theme_stylebox_override("normal", default_style)
	
func uji_grafik(a, b):
	var n = min(a, b)
	var i = 1
	var waktu_iter
	var waktu_rekursif
	while i <= n:
		waktu_iter = i * a 
		waktu_rekursif = i * b
		grafik_utama.tambah_data(waktu_iter, waktu_rekursif)
		i += 1
	
	grafik_utama._mulai_animasi()
