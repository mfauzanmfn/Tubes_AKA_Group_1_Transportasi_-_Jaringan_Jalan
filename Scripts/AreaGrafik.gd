extends Node2D

@export var lebar_grafik: float
@export var tinggi_grafik: float

@export var warna_sumbu: Color

func _draw():
	draw_line(Vector2(0,0), Vector2(0, -tinggi_grafik), warna_sumbu, 2.0)
	draw_line(Vector2(0,0), Vector2(lebar_grafik, 0), warna_sumbu, 2.0)
