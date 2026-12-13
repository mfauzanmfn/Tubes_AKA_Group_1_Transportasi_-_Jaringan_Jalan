extends Node2D

@onready var area_grafik: Node2D = $AreaGrafik
@onready var garis_iteratif: Line2D = $AreaGrafik/GarisIteratif
@onready var garis_rekursif: Line2D = $AreaGrafik/GarisRekursif

var data_iteratif: Array = []
var data_rekursif: Array = []
var nilai_n: Array = []

var label_sumbu_x: Array = []
var label_sumbu_y: Array = []
var garis_grid: Array = []

var animasi_progress: float = 0.0:
	set(value):
		animasi_progress = value
		_update_visual_grafik()
var tween_grafik: Tween

func tambah_data(waktu_iteratif: float, waktu_rekursif: float, n: String):
	data_iteratif.append(waktu_iteratif)
	data_rekursif.append(waktu_rekursif)
	nilai_n.append(n)
	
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
	for lbl in label_sumbu_y:
		lbl.queue_free()
	label_sumbu_y.clear()
	for grid in garis_grid:
		grid.queue_free()
	garis_grid.clear()
	
	var list_index_x = []
	for i in range(0, jumlah_data, 5):
		list_index_x.append(i)
	
	var index_terakhir = jumlah_data - 1
	if list_index_x[-1] != index_terakhir:
		list_index_x.append(index_terakhir)
		
	for i in list_index_x:
		var pos_x = i * jarak_x
		
		var grid_x = Line2D.new()
		grid_x.add_point(Vector2(pos_x, 0))
		grid_x.add_point(Vector2(pos_x, -area_grafik.tinggi_grafik))
		grid_x.default_color = Color(0.5, 0.5, 0.5)
		grid_x.width = 1.0

		area_grafik.add_child(grid_x)
		area_grafik.move_child(grid_x, 0)
		garis_grid.append(grid_x)
		
		var label = Label.new()
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		label.text = nilai_n[i]
		
		label.add_theme_font_size_override("font_size", 8)
		label.add_theme_color_override("font_color", Color.BLACK)
		
		
		
		label.position = Vector2(pos_x-3, 4)
		area_grafik.add_child(label)
		label_sumbu_x.append(label)
		
	var jumlah_label_y	= 5
	for j in range(jumlah_label_y + 1):
		var nilai_y = (max_data / jumlah_label_y) * j
		var pos_y = -(nilai_y * skala_y)
		
		var grid_y = Line2D.new()
		grid_y.add_point(Vector2(0, pos_y))
		grid_y.add_point(Vector2(area_grafik.lebar_grafik, pos_y))
		grid_y.default_color = Color(0.5, 0.5, 0.5)
		grid_y.width = 1.0
	
		area_grafik.add_child(grid_y)
		area_grafik.move_child(grid_y, 0)
		garis_grid.append(grid_y)
		
		var label = Label.new()
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		label.grow_horizontal = Control.GROW_DIRECTION_BEGIN
		label.text = str(int(nilai_y))
		
		
		label.add_theme_font_size_override("font_size", 8)
		label.add_theme_color_override("font_color", Color.BLACK)
		
		
		label.position = Vector2(-4, pos_y - 5)
		area_grafik.add_child(label)
		label_sumbu_y.append(label)
