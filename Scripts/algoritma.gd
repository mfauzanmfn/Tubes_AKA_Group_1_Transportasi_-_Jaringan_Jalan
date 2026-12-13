extends Node

var operasi_iteratif: int = 0

var Cop_iteratif: float = 1.0
var Cop_rekursif: float = 2.0

func hitung_fpb_iteratif(a: int, b : int) -> Dictionary:
	operasi_iteratif = 0
	var waktu_mulai = Time.get_ticks_usec()
	while b != 0:
		var r = a % b
		a = b
		b = r
		operasi_iteratif += 1
	
	var waktu_selesai = Time.get_ticks_usec()
	var durasi = float(waktu_selesai - waktu_mulai)/1000.0
	
	#if Cop_iteratif <= 0:
		#Cop_iteratif = durasi
	
	return {
		"hasil" : a,
		"operasi" : operasi_iteratif,
		"waktu" : durasi
	}

var operasi_rekursif: int = 0

func hitung_fpb_rekursif(a: int, b: int) -> Dictionary:
	operasi_rekursif = 0
	var waktu_mulai = Time.get_ticks_usec()
	
	var hasil = _rekursif_murni(a, b)
	var waktu_selesai = Time.get_ticks_usec()
	var durasi = float(waktu_selesai-waktu_mulai)/1000.0
	
	#if Cop_rekursif <= 0:
		#Cop_rekursif = durasi
	
	return {
		"hasil": hasil,
		"operasi": operasi_rekursif,
		"waktu": durasi
	}
	
func _rekursif_murni(a: int, b: int) -> int:
	operasi_rekursif += 1
	if b == 0:
		return a
	return _rekursif_murni(b, a % b)
	
func mod_string_by_int(num_str: String, divisor: int) -> int:
	var remainder = 0
	for i in range(num_str.length()):
		var digit = int(num_str[i])
		remainder = (remainder * 10 + digit) % divisor
	
	return remainder
	
func multiply_string_by_int(num_str: String, multiplier: int) -> String:
	if num_str == "0" or multiplier == 0:
		return "0"
		
	var result = ""
	var carry = 0
	
	for i in range(num_str.length() - 1, -1, -1):
		var digit = int(num_str[i])
		var prod = digit * multiplier + carry
		carry = prod / 10
		result = str(prod % 10) + result
		
	while  carry > 0:
		result = str(carry % 10) + result
		carry /= 10
		
	return result
	
func hitung_kpk_keseluruhan(data_array: Array[int]) -> String:
	var kpk_str: String = "1"
	for n in data_array:
		var sisa = mod_string_by_int(kpk_str, n)
		var fpb = hitung_fpb_iteratif(n, sisa)["hasil"]
		
		var pengali = n/fpb
		kpk_str = multiply_string_by_int(kpk_str, pengali)
		
	return kpk_str
	
	
