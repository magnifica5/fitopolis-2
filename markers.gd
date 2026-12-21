extends Control

var marker_rects: Dictionary = {}
#Acest dicționar va reține toate zonele în care trebuie desenate cercurile.
#Cheile vor fi ID-urile diferențelor găsite, iar valorile vor 
#fi dreptunghiurile Rect2 asociate acestora.

const MARKER_COLOR = Color("#35C759")

func _ready():
	resized.connect(queue_redraw)

func add_marker(id: int, hit_rect: Rect2):
	marker_rects[id] = hit_rect
	queue_redraw()

func clear_markers():
	marker_rects.clear()
	queue_redraw()

func _draw():
	for normalized_rect in marker_rects.values():
		var pixel_rect = Rect2(
			normalized_rect.position * size,
			normalized_rect.size * size
		)
		# transforma din vector in pixeli
		var center = pixel_rect.get_center()
		var radius = pixel_rect.size.length() / 2.0 + 4.0
		# ia centru si raza cercului
		draw_arc(center, radius, 0, TAU, 48, MARKER_COLOR, 3.0, true) 
		# Desenăm un cerc în jurul diferenței găsite.
		# center       - coordonatele centrului cercului
		# radius       - raza cercului, exprimată în pixeli
		# 0            - unghiul de început, exprimat în radiani
		# TAU          - unghiul de final (2 * PI = 360°), pentru un cerc complet
		# 48           - numărul de puncte unite prin segmente pentru aproximarea cercului
		# MARKER_COLOR - culoarea conturului cercului
		# 3.0          - grosimea conturului, exprimată în pixeli
		# true         - activează antialiasingul, pentru netezirea vizuală a conturului
