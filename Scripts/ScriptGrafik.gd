extends Node2D

@onready var area_grafik: Node2D = $AreaGrafik
@onready var garis_iteratif: Line2D = $AreaGrafik/GarisIteratif
@onready var garis_rekursif: Line2D = $AreaGrafik/GarisRekursif

var data_iteratif: Array = []
var data_rekursif: Array = []

var label_sumbu_x: Array = []

var animasi_progress: float = 0.0:
	set(value):
		animasi_progress = value
		_update_visual_grafik()
var tween_grafik: Tween

func tambah_data(waktu_iteratif: float, waktu_rekursif: float):
	data_iteratif.append(waktu_iteratif)
	data_rekursif.append(waktu_rekursif)
	
func _mulai_animasi():
	if tween_grafik and tween_grafik.is_running():
		tween_grafik.kill()
		
	animasi_progress = 0.0
	tween_grafik = create_tween()
	
	tween_grafik.tween_property(self, "animasi_progress", 1.0, 1.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	
func _update_visual_grafik():
	garis_iteratif.clear_points()
	garis_rekursif.clear_points()
	
	var jumlah_data = data_iteratif.size()
	if jumlah_data < 2:
		return
	
	var max_data = 0.0
	for i in range(jumlah_data):
		max_data = max(max_data, data_iteratif[i], data_rekursif[i])
		
	if max_data == 0.0:
		max_data = 1.0
	
	var jarak_x = area_grafik.lebar_grafik / (jumlah_data - 1)
	var skala_y = area_grafik.tinggi_grafik / max_data
	
	var total_segmen = jumlah_data - 1
	var progress_segmen = animasi_progress * total_segmen
	var segmen_penuh = int(progress_segmen)
	var sisa = progress_segmen - segmen_penuh
	
	for i in range(jumlah_data):
		if i <= segmen_penuh:
			var pos_x = i * jarak_x
			var pos_y_iter = -(data_iteratif[i] * skala_y)
			var pos_y_rek = -(data_rekursif[i] * skala_y)
			
			garis_iteratif.add_point(Vector2(pos_x, pos_y_iter))
			garis_rekursif.add_point(Vector2(pos_x, pos_y_rek))
		
		elif i == segmen_penuh + 1 and sisa > 0.0:
			var prev_x = (i-1) * jarak_x
			var prev_y_iter = -(data_iteratif[i-1] * skala_y)
			var prev_y_rek = -(data_rekursif[i-1] * skala_y)
			
			var target_x = i * jarak_x
			var target_y_iter = (-data_iteratif[i] * skala_y)
			var target_y_rek = -(data_rekursif[i] * skala_y)
			
			var interpol_x = lerp(prev_x, target_x, sisa)
			var interpol_y_iter = lerp(prev_y_iter, target_y_iter, sisa)
			var interpol_y_rek = lerp(prev_y_rek, target_y_rek, sisa)
			
			garis_iteratif.add_point(Vector2(interpol_x, interpol_y_iter))
			garis_rekursif.add_point(Vector2(interpol_x, interpol_y_rek))
			break 
	
	for lbl in label_sumbu_x:
		lbl.queue_free()
	label_sumbu_x.clear()
	
	for n in range(5, jumlah_data + 1, 5):
		var label = Label.new()
		label.text = str(n)
		
		label.add_theme_font_size_override("font_size", 10)
		label.add_theme_color_override("font_color", Color.BLACK)
		
		var pos_x = (n-1) * jarak_x
		
		label.position = Vector2(pos_x - 10, 10)
		area_grafik.add_child(label)
		label_sumbu_x.append(label)
	
	
	
	
	
	
	
	
	
	
	
