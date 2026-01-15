extends State

const ARAH_MAP = {
	"ui_right": {"vec": Vector2.RIGHT},
	"ui_left":  {"vec": Vector2.LEFT},
	"ui_up":    {"vec": Vector2.UP},
	"ui_down":  {"vec": Vector2.DOWN}
}

func enter():
	var animasi = player.get_animasi()
	#cek apakah ada input arah saat ini
	var arah_sekarang = get_arah_sekarang()
	if arah_sekarang != Vector2.ZERO:
		player.arah_terakhir = arah_sekarang
	
	#mulai animasi berdasarkan arah
	setup_animasi_serang(player.arah_terakhir, animasi) 
	
func  get_arah_sekarang():
	#cek input arah yang sedang ditekan
	for action in ARAH_MAP.keys():
		if Input.is_action_pressed(action):
			return ARAH_MAP[action]["vec"]
	return Vector2.ZERO
	
func setup_animasi_serang(arah, animasi):
	const kecepatan_slide = 150
	player.velocity  = arah.normalized() * kecepatan_slide
	
	#tentukan animasi serang berdasarkan arah
	if arah == Vector2.RIGHT:
		animasi.play("serang_samping")
		animasi.scale.x = 1
	elif arah == Vector2.LEFT:
		animasi.play("serang_samping")
		animasi.scale.x = -1
	elif arah == Vector2.DOWN:
		animasi.play("serang_bawah")
	elif  arah == Vector2.UP:
		animasi.play("serang_atas")
		
func physics_update(delta):
	var animasi = player.get_animasi()
	
	#kalau tombol menyerang masih  ditekan, animasi menyerang masih berjalan
	if Input.is_action_pressed("tombol_serang"):
		#cek kalau ada perubahan
		var arah_baru  = get_arah_sekarang()
		if  arah_baru != Vector2.ZERO and arah_baru != player.arah_terakhir:
			player.arah_terakhir = arah_baru
			setup_animasi_serang(player.arah_terakhir, animasi)
	else:
		#kalau tombol serang dilepas balik ke idle
		player.change_state("idle") 
