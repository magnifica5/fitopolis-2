extends Control

@onready var original_picture = $MainLayout/Images/LeftContainer/OriginalPicture
@onready var modified_picture = $MainLayout/Images/RightContainer/ModifiedPicture
var found_differences: Array[int] = []
const FOOD_PATH = "res://Fitopolis_assets/objects/regions/food_kitchen/"

var level_generator = DifferenceLevelGenerator.new()
var current_level: int = 1
var current_differences: Array[int] = []

func _ready():
	original_picture.picture_pressed.connect(_on_picture_pressed)
	modified_picture.picture_pressed.connect(_on_picture_pressed)

	test_level()


func test_level():
	found_differences.clear()
	var background_texture = load(
        "res://Fitopolis_assets/backgrounds/regions/kitchen.tres"
	)

	var objects: Array[Dictionary] = [
		{
			"id": 1,
			"texture": load(FOOD_PATH + "apple.tres"),
			"position": Vector2(0.25, 0.13),
			"width": 0.065
		},
		{
			"id": 2,
			"texture": load(FOOD_PATH + "mug.tres"),
			"position": Vector2(0.75, 0.13),
			"width": 0.075
		},
		{
			"id": 3,
			"texture": load(FOOD_PATH + "bread.tres"),
			"position": Vector2(0.43, 0.72),
			"width": 0.17
		},
		{
			"id": 4,
			"texture": load(FOOD_PATH + "teapot.tres"),
			"position": Vector2(0.67, 0.70),
			"width": 0.16
		},
		{
			"id": 5,
			"texture": load(FOOD_PATH + "glass_water.tres"),
			"position": Vector2(0.28, 0.71),
			"width": 0.065
		}
	]

	var result = level_generator.generate(objects, 3, current_level)

	current_differences = result["difference_ids"]

	original_picture.setup(background_texture, objects)
	modified_picture.setup(background_texture, result["objects"])

	print(current_differences)

func _on_picture_pressed(pressed_position: Vector2):
	for id in current_differences:
		var hit_rect: Rect2 = original_picture.get_object_rect(id)

		if hit_rect.has_point(pressed_position):
			if found_differences.has(id):
				return

			found_differences.append(id)
			original_picture.mark_difference(id, hit_rect)
			modified_picture.mark_difference(id, hit_rect)

			print("Diferenta gasita: ", id)
			print(found_differences.size(), "/", current_differences.size())

			if found_differences.size() == current_differences.size():
				print("Nivel finalizat!")

			return

	print("Gresit!")
