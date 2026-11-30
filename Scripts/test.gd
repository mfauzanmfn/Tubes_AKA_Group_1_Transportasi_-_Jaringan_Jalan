extends Node2D

@onready var garis_iteratif: Line2D = $AreaGrafik/GarisIteratif
@onready var garis_rekursif: Line2D = $AreaGrafik/GarisRekursif
@onready var area_grafik = $AreaGrafik

var data_iteratif: Array = []
var data_rekursif: Array = []

# Variabel yang akan dianimasikan oleh Tween (0.0 sampai 1.0)
var animasi_progress: float = 0.0:
	set(value):
		animasi_progress = value
		_update_visual_grafik() # Panggil fungsi update setiap kali nilai berubah

var tween_grafik: Tween

# Fungsi untuk menambahkan data dan memicu animasi
func tambah_data(waktu_iteratif: float, waktu_rekursif: float):
	data_iteratif.append(waktu_iteratif)
	data_rekursif.append(waktu_rekursif)
	_mulai_animasi()

# Fungsi untuk menjalankan Tween
func _mulai_animasi():
	# Hentikan animasi sebelumnya jika masih berjalan
	if tween_grafik and tween_grafik.is_running():
		tween_grafik.kill()
	
	animasi_progress = 0.0 # Reset ke awal
	tween_grafik = create_tween()
	
	# Animasi dari 0.0 ke 1.0 selama 1.5 detik dengan efek melambat di akhir
	tween_grafik.tween_property(self, "animasi_progress", 1.0, 1.5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

# Fungsi yang menggambar ulang garis berdasarkan nilai animasi_progress
func _update_visual_grafik():
	garis_iteratif.clear_points()
	garis_rekursif.clear_points()
	
	var jumlah_data = data_iteratif.size()
	if jumlah_data < 2:
		return # Butuh minimal 2 titik untuk membuat garis
		
	var max_data = 0.0
	for i in range(jumlah_data):
		max_data = max(max_data, data_iteratif[i], data_rekursif[i])
	
	if max_data == 0.0: max_data = 1.0
	
	var jarak_x = area_grafik.lebar_grafik / (jumlah_data - 1)
	var skala_y = area_grafik.tinggi_grafik / max_data
	
	# Hitung berapa banyak segmen garis yang sudah harus digambar
	var total_segmen = jumlah_data - 1
	var progress_segmen = animasi_progress * total_segmen
	var segmen_penuh = int(progress_segmen)
	var sisa = progress_segmen - segmen_penuh
	
	for i in range(jumlah_data):
		if i <= segmen_penuh:
			# Gambar titik penuh
			var pos_x = i * jarak_x
			var pos_y_iter = -(data_iteratif[i] * skala_y)
			var pos_y_rek = -(data_rekursif[i] * skala_y)
			
			garis_iteratif.add_point(Vector2(pos_x, pos_y_iter))
			garis_rekursif.add_point(Vector2(pos_x, pos_y_rek))
			
		elif i == segmen_penuh + 1 and sisa > 0.0:
			# Gambar titik parsial (interpolasi di ujung garis)
			# Titik sebelumnya
			var prev_x = (i - 1) * jarak_x
			var prev_y_iter = -(data_iteratif[i - 1] * skala_y)
			var prev_y_rek = -(data_rekursif[i - 1] * skala_y)
			
			# Titik tujuan
			var target_x = i * jarak_x
			var target_y_iter = -(data_iteratif[i] * skala_y)
			var target_y_rek = -(data_rekursif[i] * skala_y)
			
			# Interpolasi linear (lerp) berdasarkan sisa progress
			var interpol_x = lerp(prev_x, target_x, sisa)
			var interpol_y_iter = lerp(prev_y_iter, target_y_iter, sisa)
			var interpol_y_rek = lerp(prev_y_rek, target_y_rek, sisa)
			
			garis_iteratif.add_point(Vector2(interpol_x, interpol_y_iter))
			garis_rekursif.add_point(Vector2(interpol_x, interpol_y_rek))
			break # Hentikan loop karena ujung garis sudah digambar
