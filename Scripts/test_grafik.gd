extends Control
@onready var grafik_utama: Node2D = $GrafikUtama

var n: int

func _ready() -> void:
	uji_grafik()
	
func uji_grafik():
	n = 20
	var i = 1
	var waktu_iter
	var waktu_rekursif
	while i <= n:
		waktu_iter = i * i 
		waktu_rekursif = i
		grafik_utama.tambah_data(waktu_iter, waktu_rekursif)
		i += 1
	
	grafik_utama._mulai_animasi()

	
	
