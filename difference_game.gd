extends Control

@onready var original_picture = $MainLayout/Images/LeftContainer/OriginalPicture
@onready var modified_picture = $MainLayout/Images/RightContainer/ModifiedPicture
@onready var level_label: Label = $MainLayout/TopBar/LevelLabel
@onready var differences_label: Label = $MainLayout/TopBar/DifferencesLabel
@onready var next_level_button: Button = $MainLayout/BottomBar/NextLevelButton

var theme_catalog = DifferenceThemeCatalog.new()

var level_generator = DifferenceLevelGenerator.new()
var current_level: int = 1
var current_differences: Array[int] = []
var found_differences: Array[int] = []
var level_completed: bool = false

func _ready():
	original_picture.picture_pressed.connect(_on_picture_pressed)
	modified_picture.picture_pressed.connect(_on_picture_pressed)
	next_level_button.pressed.connect(_on_next_level_pressed)
	start_level()

func get_difference_count() -> int: # functia asta se ocupa cu nr de diferente ce trebuie generate in functie de level
	if current_level <= 5:
		return 2
	elif current_level <= 15:
		return 3
	else:
		return 4

func start_level():
	found_differences.clear()
	level_completed = false
	next_level_button.disabled = true

	var level_data: Dictionary = theme_catalog.get_level_data(current_level)

	var background_texture: Texture2D = level_data["background"]
	var objects: Array[Dictionary] = level_data["objects"]

	var result = level_generator.generate(objects, get_difference_count(), current_level)

	current_differences = result["difference_ids"]

	original_picture.setup(background_texture, objects)
	modified_picture.setup(background_texture, result["objects"])

	update_ui()

func update_ui():
	level_label.text = "Nivelul " + str(current_level)
	differences_label.text = "Diferențe: " + str(found_differences.size()) + "/" + str(current_differences.size())

func _on_picture_pressed(pressed_position: Vector2):
	if level_completed:
		return

	for id in current_differences:
		var hit_rect: Rect2 = original_picture.get_object_rect(id)

		if hit_rect.has_point(pressed_position):
			if found_differences.has(id):
				return

			found_differences.append(id)

			original_picture.mark_difference(id, hit_rect)
			modified_picture.mark_difference(id, hit_rect)

			update_ui()

			if found_differences.size() == current_differences.size():
				complete_level()

			return

	print("Gresit!")

func complete_level():
	level_completed = true
	next_level_button.disabled = false
	print("Nivel finalizat!")

func _on_next_level_pressed():
	if not level_completed:
		return

	current_level += 1
	start_level()
