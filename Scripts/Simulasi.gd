extends Control

@onready var grafik_utama: Node2D = $GrafikUtama
@onready var algoritma: Node = $Algoritma
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var back_button: TouchScreenButton = $Back_button_container/Back_button
@onready var label_hasil: Label = $LabelHasil
@onready var label_kpk: Label = $LabelKPK
var kpk_tween: Tween
var target_kpk_string: String = ""
@onready var counter: AudioStreamPlayer = $Counter

var data: Array[int] = []



func _ready() -> void:
	if SceneManager.pilihan_data == "deret_kuadrat":
		insert_kuadrat()
	else:
		insert_fibo()
	back_button.pressed.connect(_on_back_button_pressed)
	grafik_utama.visible = true
	animation_player.play("in")
	await animation_player.animation_finished
	jalankan_simulasi()

func insert_kuadrat():
	for i in range(1, 51):
		data.append(i*i*10)

func insert_fibo():
	data.resize(25)
	data[0] = 1
	data[1] = 1
	for i in range(2, data.size()):
		var n = data[i-1] + data[i-2]
		data[i] = n
	
	
func sortAsc():
	var min_idx: int
	for i in range(data.size() - 1):
		min_idx = i
		for j in range(i + 1, data.size()):
			if data[j] < data[min_idx]:
				min_idx = j
		if min_idx != i:
			var temp: int = data[i]
			data[i] = data[min_idx]
			data[min_idx] = temp

func jalankan_simulasi():
	grafik_utama.data_iteratif.clear()
	grafik_utama.data_rekursif.clear()
	
	for i in range(data.size()):
		var n = data[i]
		var a = n
		var b = 1
		if i > 0:
			b = data[i-1]
		
		var hasil_iter = algoritma.hitung_fpb_iteratif(a, b)
		var hasil_rek = algoritma.hitung_fpb_rekursif(a, b)
		
		var t_iteratif = algoritma.Cop_iteratif * hasil_iter["operasi"]
		var t_rekursif = algoritma.Cop_rekursif * hasil_rek["operasi"]
	
		grafik_utama.tambah_data(t_iteratif, t_rekursif, str(b))
		
	grafik_utama._mulai_animasi()
	
	label_hasil.visible = true
	var Tn: String
	if SceneManager.pilihan_algoritma == "iteratif":
		Tn = str(grafik_utama.data_iteratif[grafik_utama.data_iteratif.size()-1])
	else:
		Tn = str(grafik_utama.data_rekursif[grafik_utama.data_rekursif.size()-1])
	label_hasil.text = ("Algoritma " + SceneManager.pilihan_algoritma + 
	" memiliki running time " + Tn + 
	" untuk input size terbesar n = " + str(data[data.size()-2]))
	
	var hasil_kpk = algoritma.hitung_kpk_keseluruhan(data)
	animate_kpk(hasil_kpk)
	
func animate_kpk(target: String):
	if kpk_tween:
		kpk_tween.kill()
		
	target_kpk_string = target
	label_kpk.text = "Waktu Keberangkatan Bersama (KPK): 0"
	
	kpk_tween = create_tween()
	kpk_tween.tween_method(_update_kpk_counter, 0.0, 1.0, 3.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	counter.play()
	
func _update_kpk_counter(progress: float):
	if target_kpk_string.is_empty():
		return
	
	var total_len = target_kpk_string.length()
	
	if progress >= 1.0:
		counter.stop()
		label_kpk.text = "Waktu Keberangkatan Bersama (KPK): " + target_kpk_string
		return
	
	var current_len = int(total_len * progress)
	if current_len == 0:
		label_kpk.text = "Waktu Keberangkatan Bersama (KPK): 0"
	else:
		var visible_part = target_kpk_string.substr(total_len - current_len)
		label_kpk.text = "Waktu Keberangkatan Bersama (KPK): " + visible_part		
	
func _on_back_button_pressed() -> void:
	animation_player.play("out")
	await animation_player.animation_finished
	get_tree().change_scene_to_file(SceneManager.Scenes_path["menu_opsi"])
