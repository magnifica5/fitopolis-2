extends RefCounted
class_name DifferenceThemeCatalog

const BACKGROUND_PATH = "res://Fitopolis_assets/backgrounds/regions/"
const OBJECT_PATH = "res://Fitopolis_assets/objects/regions/"

const THEMES = [
	{
		"background": "kitchen",
		"group": "food_kitchen",
		"slots": [
			[Vector2(0.28, 0.155), Vector2(0.12, 0.13), ["apple", "pear"]],
			[Vector2(0.76, 0.155), Vector2(0.12, 0.13), ["mug", "glass_water"]],
			[Vector2(0.28, 0.29), Vector2(0.12, 0.115), ["orange", "banana"]],
			[Vector2(0.76, 0.29), Vector2(0.12, 0.115), ["tomato", "strawberry"]],
			[Vector2(0.32, 0.75), Vector2(0.13, 0.16), ["bread", "plate"]],
			[Vector2(0.51, 0.76), Vector2(0.16, 0.19), ["teapot", "picnic_basket"]],
			[Vector2(0.70, 0.75), Vector2(0.14, 0.17), ["carrot", "cucumber", "broccoli", "grapes"]]
		]
	},
	{
		"background": "bedroom",
		"group": "home_toys_hygiene",
		"slots": [
			[Vector2(0.78, 0.35), Vector2(0.10, 0.14), ["alarm_clock", "water_bottle"]],
			[Vector2(0.91, 0.35), Vector2(0.10, 0.14), ["book", "hairbrush"]],
			[Vector2(0.15, 0.66), Vector2(0.14, 0.24), ["teddy_bear", "pillow"]],
			[Vector2(0.35, 0.93), Vector2(0.14, 0.17), ["toy_train"]],
			[Vector2(0.56, 0.93), Vector2(0.13, 0.19), ["red_shirt", "green_backpack"]],
			[Vector2(0.73, 0.91), Vector2(0.12, 0.13), ["slippers"]],
			[Vector2(0.44, 0.70), Vector2(0.13, 0.16), ["toy_blocks"]]
		]
	},
	{
		"background": "beach",
		"group": "picnic_play_beach",
		"slots": [
			[Vector2(0.15, 0.70), Vector2(0.12, 0.17), ["bucket", "toy_boat"]],
			[Vector2(0.34, 0.70), Vector2(0.13, 0.18), ["beach_ball", "toy_car"]],
			[Vector2(0.54, 0.72), Vector2(0.13, 0.18), ["sand_shovel", "picnic_flask"]],
			[Vector2(0.76, 0.76), Vector2(0.13, 0.15), ["binoculars", "camera"]],
			[Vector2(0.28, 0.93), Vector2(0.14, 0.15), ["sun_hat", "picnic_cloth"]],
			[Vector2(0.49, 0.94), Vector2(0.15, 0.15), ["sandwich"]],
			[Vector2(0.67, 0.93), Vector2(0.085, 0.09), ["seashell", "starfish"]]
		]
	}
]

func get_object_count(level_number: int) -> int:
	if level_number <= 5:
		return 5
	elif level_number <= 15:
		return 6
	else:
		return 7

func get_level_data(level_number: int) -> Dictionary:
	var theme_index: int = (level_number - 1) % THEMES.size()
	var theme: Dictionary = THEMES[theme_index]

	var rng = RandomNumberGenerator.new()
	rng.seed = hash("fitopolis_layout_" + str(level_number))

	var background_texture: Texture2D = load(
		BACKGROUND_PATH + theme["background"] + ".tres"
	)

	var background_ratio: float = float(background_texture.get_width()) / background_texture.get_height()

	var available_slots: Array = theme["slots"].duplicate()
	var objects: Array[Dictionary] = []

	var object_count: int = mini(
		get_object_count(level_number),
		available_slots.size()
	)

	for i in range(object_count):
		var random_slot_index: int = rng.randi_range(0, available_slots.size() - 1)
		var slot: Array = available_slots.pop_at(random_slot_index)

		var anchor: Vector2 = slot[0]
		var max_size: Vector2 = slot[1]
		var choices: Array = slot[2]

		var object_name: String = choices[rng.randi_range(0, choices.size() - 1)]

		var texture_path: String = OBJECT_PATH + theme["group"] + "/" + object_name + ".tres"
		var texture: Texture2D = load(texture_path)

		var height_per_width: float = background_ratio * float(texture.get_height()) / texture.get_width()

		var width: float = minf(
			max_size.x,
			max_size.y / height_per_width
		)

		width *= rng.randf_range(0.85, 1.0)

		var height: float = width * height_per_width
		var center: Vector2 = anchor - Vector2(0, height / 2.0)

		objects.append({
			"id": i + 1,
			"texture": texture,
			"position": center,
			"width": width
		})

	return {
		"background": background_texture,
		"objects": objects
	}
