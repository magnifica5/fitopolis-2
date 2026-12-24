extends Control
signal picture_pressed(normalized_position: Vector2)
@onready var background: TextureRect = $Background
@onready var objects_layer: Control = $Objects
@onready var markers = $Markers
@onready var frame: TextureRect = $Frame
# Datele obiectelor din imagine face referire la caracteristicile lor efectiv
var objects_data: Array[Dictionary] = []

# Nodurile obiectelor, identificate prin ID - face referire la texture rect
var object_nodes: Dictionary = {}


func _ready():
	resized.connect(_update_objects_layout)
	resized.connect(_update_frame_layout)

	_update_frame_layout()


func setup(background_texture: Texture2D, new_objects: Array[Dictionary]):
	markers.clear_markers()
	background.texture = background_texture

	# Fiecare imagine are propria configurație
	objects_data = new_objects.duplicate(true)

	# Eliminăm obiectele nivelului anterior
	for child in objects_layer.get_children():
		objects_layer.remove_child(child) # strege din scena
		child.queue_free() # sterge din memorie

	object_nodes.clear()

	# Creăm obiectele noului nivel
	for data in objects_data:
		var object = TextureRect.new()

		object.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		object.stretch_mode = TextureRect.STRETCH_SCALE
		object.mouse_filter = Control.MOUSE_FILTER_IGNORE

		object.texture = data["texture"]
		object.visible = data.get("visible", true)
		object.modulate = data.get("modulate", Color.WHITE)

		objects_layer.add_child(object)

		# Asociem fiecărui ID nodul corespunzător
		object_nodes[data["id"]] = object

	_update_objects_layout()


func _update_objects_layout():
	for data in objects_data:
		var object: TextureRect = object_nodes[data["id"]]

		# Calculăm lățimea relativ la dimensiunea imaginii
		var object_width: float = size.x * data["width"]

		# Păstrăm proporțiile obiectului
		var object_height: float = (
			object_width *
			object.texture.get_height() /
			object.texture.get_width()
		)

		object.size = Vector2(object_width, object_height)

		# Transformăm coordonatele relative în pixeli
		var center_position: Vector2 = data["position"] * size

		# Poziționăm centrul obiectului la coordonatele date
		object.position = center_position - object.size / 2.0

func _gui_input(event: InputEvent): # metoda speciala a clasei control ce detecteaza input
	if event is InputEventMouseButton: # daca este input gen click
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if size.x > 0 and size.y > 0: # ne asiguram ca niciuna nu e 0
				var normalized_position = event.position / size # calculam pozitia 
				picture_pressed.emit(normalized_position) # transmitem semnalul
				accept_event()
#accept_event() marchează evenimentul ca fiind procesat, împiedicând propagarea ulterioară inutilă a acestuia.

func get_object_rect(id: int) -> Rect2:
	if not object_nodes.has(id):
		return Rect2()

	if size.x <= 0 or size.y <= 0:
		return Rect2()

	var object: TextureRect = object_nodes[id]

	return Rect2(
		object.position / size,
		object.size / size
	)

func mark_difference(id: int, hit_rect: Rect2):
	markers.add_marker(id, hit_rect)

func _update_frame_layout():

	# Dimensiunea completă a texturii ramei.
	var texture_size = Vector2(800, 504)

	# Poziția deschiderii interioare a ramei.
	var opening_position = Vector2(29, 61)

	# Dimensiunea deschiderii interioare.
	var opening_size = Vector2(724, 409)

	# Factorul de redimensionare necesar pentru ca
	# deschiderea să coincidă cu imaginea jocului.
	var scale_factor = size / opening_size

	# Folosim ancore fixe în colțul din stânga sus.
	frame.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)

	# Redimensionăm textura completă a ramei.
	frame.size = texture_size * scale_factor

	# Corectăm poziția ramei pe baza deschiderii reale.
	frame.position = -opening_position * scale_factor
