extends Control

@onready var grafik_utama: Node2D = $GrafikUtama
@onready var algoritma: Node = $Algoritma


var data: Array[int] = []

func _ready() -> void:
	for i in range(1, 51):
		data.append(i * i * 10)
	grafik_utama.visible = true
	jalankan_simulasi()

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
	
		grafik_utama.tambah_data(t_iteratif, t_rekursif, str(n))
		
	grafik_utama._mulai_animasi()

	var hasil_kpk = algoritma.hitung_kpk_keseluruhan(data)
