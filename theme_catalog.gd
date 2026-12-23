extends RefCounted
class_name DifferenceThemeCatalog

# Căile către resursele grafice.
const BACKGROUND_PATH = "res://Fitopolis_assets/backgrounds/regions/"
const OBJECT_PATH = "res://Fitopolis_assets/objects/regions/"

# Fiecare rând conține:
# 0 - vectorul coordonatelor X
# 1 - coordonata Y comună
# 2 - dimensiunea maximă a unui slot
# 3 - vectorul obiectelor compatibile

const THEMES = [
	# Bucătărie: rafturi, blat și masă.
	{
		"background": "kitchen",
		"group": "food_kitchen",
		"rows": [
			[[0.22, 0.34, 0.72, 0.82], 0.153, Vector2(0.085, 0.125), ["apple", "pear", "mug", "glass_water"]],
			[[0.22, 0.34, 0.72, 0.82], 0.292, Vector2(0.085, 0.12), ["orange", "banana", "tomato", "strawberry"]],
			[[0.25, 0.37, 0.70, 0.82], 0.46, Vector2(0.095, 0.12), ["carrot", "cucumber", "broccoli", "grapes"]],
			[[0.27, 0.42, 0.57, 0.72], 0.78, Vector2(0.13, 0.17), ["bread", "plate", "teapot", "picnic_basket"]]
		]
	},

	# Dormitor: comodă, pat și podea.
	{
		"background": "bedroom",
		"group": "home_toys_hygiene",
		"rows": [
			[[0.755, 0.85, 0.945], 0.35, Vector2(0.08, 0.13), ["alarm_clock", "book", "hairbrush"]],
			[[0.12, 0.25], 0.68, Vector2(0.11, 0.18), ["teddy_bear", "pillow"]],
			[[0.30, 0.43, 0.56, 0.69, 0.82], 0.83, Vector2(0.11, 0.14), ["toy_train", "toy_blocks", "red_shirt", "green_backpack", "slippers"]],
			[[0.16, 0.29, 0.42, 0.55, 0.68, 0.81], 0.98, Vector2(0.11, 0.13), ["toy_train", "toy_blocks", "book", "water_bottle", "teddy_bear", "slippers"]]
		]
	},

	# Plajă: obiecte amplasate pe nisip.
	{
		"background": "beach",
		"group": "picnic_play_beach",
		"rows": [
			[[0.18, 0.35, 0.52, 0.69], 0.65, Vector2(0.12, 0.10), ["bucket", "toy_boat", "beach_ball", "toy_car"]],
			[[0.15, 0.29, 0.43, 0.57, 0.71, 0.85], 0.81, Vector2(0.12, 0.14), ["sand_shovel", "picnic_flask", "camera", "binoculars", "sun_hat", "sandwich"]],
			[[0.13, 0.27, 0.41, 0.55, 0.69, 0.83], 0.97, Vector2(0.12, 0.14), ["seashell", "starfish", "picnic_cloth", "bucket", "beach_ball", "toy_boat"]]
		]
	},

	# Baie: rafturi, chiuvetă, cadă și podea.
	{
		"background": "bathroom",
		"group": "home_toys_hygiene",
		"rows": [
			[[0.395, 0.465, 0.535, 0.605], 0.165, Vector2(0.062, 0.13), ["toothbrush_cup", "toothpaste", "hairbrush", "soap"]],
			[[0.395, 0.465, 0.535, 0.605], 0.315, Vector2(0.062, 0.13), ["towel", "toothpaste", "soap", "water_bottle"]],
			[[0.14, 0.26], 0.53, Vector2(0.085, 0.12), ["soap", "toothbrush_cup"]],
			[[0.52, 0.66, 0.80], 0.59, Vector2(0.12, 0.12), ["rubber_duck", "towel", "soap"]],
			[[0.22, 0.50, 0.79], 0.96, Vector2(0.12, 0.17), ["slippers", "towel", "rubber_duck"]]
		]
	},

	# Clasă: dulap și bănci.
	{
		"background": "classroom",
		"group": "school_sports",
		"rows": [
			[[0.865, 0.95], 0.26, Vector2(0.07, 0.08), ["school_bag", "notebook"]],
			[[0.865, 0.95], 0.37, Vector2(0.07, 0.08), ["glue_stick", "eraser"]],
			[[0.16, 0.26, 0.45, 0.55, 0.76, 0.86], 0.69, Vector2(0.09, 0.10), ["notebook", "ruler", "pencil", "eraser", "scissors", "glue_stick"]],
			[[0.12, 0.23, 0.45, 0.56, 0.78, 0.89], 0.85, Vector2(0.09, 0.11), ["notebook", "ruler", "pencil", "school_bag", "paint_palette", "scissors"]]
		]
	},

	# Atelier de creație: rafturi și masă.
	{
		"background": "craft_room",
		"group": "school_sports",
		"rows": [
			[[0.32, 0.47], 0.137, Vector2(0.12, 0.11), ["glue_stick", "eraser"]],
			[[0.32, 0.47], 0.244, Vector2(0.12, 0.095), ["pencil", "ruler"]],
			[[0.64, 0.72, 0.83, 0.92], 0.17, Vector2(0.07, 0.08), ["notebook", "glue_stick", "eraser", "paint_palette"]],
			[[0.64, 0.72, 0.83, 0.92], 0.28, Vector2(0.07, 0.08), ["scissors", "ruler", "pencil", "notebook"]],
			[[0.25, 0.41, 0.57, 0.73], 0.61, Vector2(0.13, 0.18), ["paint_palette", "scissors", "glue_stick", "notebook"]]
		]
	},

	# Grădină: straturi de plante.
	{
		"background": "garden",
		"group": "garden",
		"rows": [
			[[0.16, 0.28, 0.40, 0.60, 0.72, 0.84], 0.54, Vector2(0.10, 0.13), ["sunflower", "blue_flower", "sprout", "potted_plant", "flowerpot", "butterfly"]],
			[[0.16, 0.28, 0.40, 0.60, 0.72, 0.84], 0.70, Vector2(0.10, 0.13), ["snail", "ladybug", "leaf", "sprout", "blue_flower", "flowerpot"]],
			[[0.14, 0.32, 0.68, 0.86], 0.88, Vector2(0.14, 0.16), ["watering_can", "garden_boot", "harvest_basket", "garden_glove", "garden_shovel", "rake"]]
		]
	},

	# Parc: cer și zone cu iarbă.
	{
		"background": "park",
		"group": "picnic_play_beach",
		"rows": [
			[[0.45], 0.35, Vector2(0.14, 0.23), ["kite"]],
			[[0.20, 0.35, 0.50, 0.65, 0.80], 0.63, Vector2(0.12, 0.13), ["scooter", "beach_ball", "toy_car", "sun_hat", "umbrella"]],
			[[0.13, 0.31, 0.49, 0.67, 0.85], 0.80, Vector2(0.13, 0.15), ["picnic_flask", "sandwich", "camera", "binoculars", "picnic_cloth"]],
			[[0.19, 0.34, 0.50, 0.66, 0.81], 0.97, Vector2(0.13, 0.15), ["scooter", "beach_ball", "toy_car", "sun_hat", "umbrella"]]
		]
	},

	# Picnic: masă, iarbă și pătură.
	{
		"background": "picnic",
		"group": "picnic_play_beach",
		"rows": [
			[[0.21, 0.29, 0.37], 0.53, Vector2(0.07, 0.12), ["picnic_flask", "camera", "sandwich"]],
			[[0.16, 0.29, 0.40, 0.68, 0.86], 0.65, Vector2(0.10, 0.11), ["beach_ball", "toy_car", "scooter", "umbrella", "kite"]],
			[[0.43, 0.55, 0.67, 0.79], 0.78, Vector2(0.10, 0.10), ["sandwich", "sun_hat", "binoculars", "picnic_flask"]],
			[[0.43, 0.55, 0.67, 0.79], 0.90, Vector2(0.10, 0.11), ["camera", "sun_hat", "picnic_cloth", "sandwich"]]
		]
	},

	# Loc de joacă: iarbă și cutia cu nisip.
	{
		"background": "playground",
		"group": "picnic_play_beach",
		"rows": [
			[[0.13, 0.32, 0.47, 0.86], 0.64, Vector2(0.12, 0.12), ["sun_hat", "scooter", "beach_ball", "toy_car"]],
			[[0.61, 0.72, 0.82, 0.92], 0.80, Vector2(0.085, 0.14), ["bucket", "sand_shovel", "toy_boat", "toy_car"]],
			[[0.09, 0.21, 0.33, 0.45], 0.84, Vector2(0.105, 0.15), ["beach_ball", "scooter", "sun_hat", "toy_car"]],
			[[0.22, 0.42, 0.62, 0.82], 0.98, Vector2(0.12, 0.12), ["bucket", "toy_boat", "sand_shovel", "beach_ball"]]
		]
	},

	# Sală de sport: două rânduri de echipamente.
	{
		"background": "sports_hall",
		"group": "school_sports",
		"rows": [
			[[0.08, 0.20, 0.32, 0.44, 0.56, 0.68, 0.80, 0.92], 0.78, Vector2(0.105, 0.16), ["soccer_ball", "basketball", "cone", "tennis_racket", "dumbbell", "skipping_rope", "exercise_mat", "shuttlecock"]],
			[[0.08, 0.20, 0.32, 0.44, 0.56, 0.68, 0.80, 0.92], 0.98, Vector2(0.105, 0.18), ["soccer_ball", "basketball", "cone", "tennis_racket", "dumbbell", "skipping_rope", "exercise_mat", "shuttlecock"]]
		]
	},

	# Supermarket: rafturi, coșuri și tejghea.
	{
		"background": "supermarket",
		"group": "food_kitchen",
		"rows": [
			[[0.085, 0.175, 0.295, 0.385, 0.505, 0.595], 0.42, Vector2(0.075, 0.11), ["apple", "pear", "banana", "orange", "grapes", "strawberry"]],
			[[0.105, 0.195, 0.315, 0.405, 0.525, 0.615], 0.56, Vector2(0.075, 0.11), ["carrot", "cucumber", "broccoli", "tomato", "bread", "mug"]],
			[[0.15, 0.35, 0.56], 0.74, Vector2(0.13, 0.10), ["apple", "orange", "bread", "pear"]],
			[[0.78], 0.54, Vector2(0.12, 0.12), ["picnic_basket"]]
		]
	}
]


# Determină numărul obiectelor din imagine.
func get_object_count(level_number: int) -> int:

	# Primele cinci niveluri au numai cinci obiecte.
	if level_number <= 5:
		return 5

	# Creștem numărul obiectelor la fiecare zece niveluri.
	# Numărul maxim este limitat la 16.
	return mini(7 + floori((level_number - 6) / 10.0), 16)


# Transformă rândurile din catalog în sloturi individuale.
func build_slots(rows: Array) -> Array:

	# Vectorul în care construim sloturile.
	var slots: Array = []

	# Parcurgem fiecare rând al temei.
	for row in rows:

		# Parcurgem toate coordonatele X din rând.
		for x in row[0]:

			# Construim un slot folosind coordonata X curentă,
			# coordonata Y comună, dimensiunea maximă și
			# lista obiectelor compatibile.
			slots.append([
				Vector2(x, row[1]),
				row[2],
				row[3]
			])

	return slots


# Generează configurația imaginii originale.
func get_level_data(level_number: int) -> Dictionary:

	# Selectăm tema nivelului.
	var theme_index: int = (level_number - 1) % THEMES.size()
	var theme: Dictionary = THEMES[theme_index]

	# Inițializăm generatorul aleatoriu determinist.
	var rng = RandomNumberGenerator.new()
	rng.seed = hash("fitopolis_layout_" + str(level_number))

	# Încărcăm fundalul.
	var background_texture: Texture2D = load(
		BACKGROUND_PATH + theme["background"] + ".tres"
	)

	var background_ratio: float = float(background_texture.get_width()) / background_texture.get_height()

	# Construim toate sloturile temei.
	var available_slots: Array = build_slots(theme["rows"])

	var used_names: Dictionary = {}
	var objects: Array[Dictionary] = []

	var object_count: int = mini(
		get_object_count(level_number),
		available_slots.size()
	)

	# Selectăm sloturile astfel încât să fie cât mai răspândite.
	var selected_slots: Array = select_spread_slots(
		available_slots,
		object_count,
		rng,
		background_ratio
	)

	for i in range(selected_slots.size()):

		var slot: Array = selected_slots[i]

		var anchor: Vector2 = slot[0]
		var max_size: Vector2 = slot[1]
		var choices: Array = slot[2]

		# Evităm repetarea obiectelor atunci când este posibil.
		var unused_choices: Array = []

		for object_name in choices:
			if not used_names.has(object_name):
				unused_choices.append(object_name)

		if unused_choices.is_empty():
			unused_choices = choices

		var selected_name: String = unused_choices[
			rng.randi_range(0, unused_choices.size() - 1)
		]

		used_names[selected_name] = true

		# Încărcăm textura obiectului.
		var texture_path: String = OBJECT_PATH + theme["group"] + "/" + selected_name + ".tres"
		var texture: Texture2D = load(texture_path)

		# Calculăm raportul dimensiunilor normalizate.
		var height_per_width: float = background_ratio * float(texture.get_height()) / texture.get_width()

		# Calculăm lățimea maximă în interiorul slotului.
		var width: float = minf(
			max_size.x,
			max_size.y / height_per_width
		)

		# Reducem variația aleatorie a dimensiunii la 5%.
		# Obiectele vor fi mai mari decât în versiunea anterioară.
		width *= rng.randf_range(0.95, 1.0)

		var height: float = width * height_per_width
		var center: Vector2 = anchor - Vector2(0, height / 2.0)

		objects.append({
			"id": i + 1,
			"texture": texture,
			"position": center,
			"width": width
		})

	# Încercăm să mărim suplimentar obiectele
	# care au suficient spațiu în jurul lor.
	enlarge_objects(objects, background_ratio)

	return {
		"background": background_texture,
		"objects": objects
	}


# Selectează sloturi cât mai îndepărtate unele de altele.
func select_spread_slots(
	available_slots: Array,
	object_count: int,
	rng: RandomNumberGenerator,
	background_ratio: float
) -> Array:

	# Copiem vectorul pentru a nu modifica lista primită.
	var remaining_slots: Array = available_slots.duplicate()
	var selected_slots: Array = []

	if object_count <= 0 or remaining_slots.is_empty():
		return selected_slots

	# Primul slot este ales complet aleatoriu.
	var first_index: int = rng.randi_range(
		0, remaining_slots.size() - 1
	)

	selected_slots.append(
		remaining_slots.pop_at(first_index)
	)

	# Continuăm până când avem suficiente sloturi.
	while selected_slots.size() < object_count and not remaining_slots.is_empty():

		var best_index: int = 0
		var best_score: float = -1.0

		# Analizăm fiecare slot care nu a fost încă selectat.
		for i in range(remaining_slots.size()):

			var candidate_anchor: Vector2 = remaining_slots[i][0]
			var min_distance: float = INF

			# Calculăm distanța față de fiecare slot ales anterior.
			for selected_slot in selected_slots:

				var selected_anchor: Vector2 = selected_slot[0]
				var difference: Vector2 = candidate_anchor - selected_anchor

				# Corectăm distanța în funcție de proporția imaginii.
				difference.x *= background_ratio

				var distance: float = difference.length()

				# Reținem distanța față de cel mai apropiat slot.
				min_distance = minf(min_distance, distance)

			# Introducem puțină aleatorietate pentru diversitate.
			var score: float = min_distance * rng.randf_range(0.85, 1.15)

			# Reținem cel mai bun slot disponibil.
			if score > best_score:
				best_score = score
				best_index = i

		# Adăugăm slotul ales și îl eliminăm dintre cele disponibile.
		selected_slots.append(
			remaining_slots.pop_at(best_index)
		)

	return selected_slots


# Calculează dreptunghiul normalizat ocupat de un obiect.
func get_layout_rect(
	data: Dictionary,
	background_ratio: float
) -> Rect2:

	var texture: Texture2D = data["texture"]
	var width: float = data["width"]

	# Calculăm înălțimea normalizată a obiectului.
	var height: float = width * background_ratio \
		* float(texture.get_height()) / texture.get_width()

	var object_size = Vector2(width, height)
	var center: Vector2 = data["position"]

	# Rect2 necesită poziția colțului din stânga sus,
	# nu poziția centrului.
	return Rect2(
		center - object_size / 2.0,
		object_size
	)


# Mărește obiectele numai dacă există suficient spațiu.
func enlarge_objects(
	objects: Array[Dictionary],
	background_ratio: float
):

	# Dreptunghiul care reprezintă întreaga imagine.
	var image_bounds = Rect2(Vector2.ZERO, Vector2.ONE)

	for i in range(objects.size()):

		var old_rect: Rect2 = get_layout_rect(
			objects[i],
			background_ratio
		)

		# Determinăm punctul de ancorare de la baza obiectului.
		var anchor = Vector2(
			old_rect.get_center().x,
			old_rect.end.y
		)

		# Încercăm mai întâi o mărire de 20%.
		# Dacă nu este posibilă, încercăm valori mai mici.
		for factor in [1.20, 1.15, 1.10, 1.05]:

			var new_size: Vector2 = old_rect.size * factor

			var candidate_rect = Rect2(
				anchor - Vector2(new_size.x / 2.0, new_size.y),
				new_size
			)

			# Verificăm dacă obiectul rămâne în interiorul imaginii.
			if not image_bounds.encloses(candidate_rect):
				continue

			var can_enlarge: bool = true

			# Verificăm fiecare dintre celelalte obiecte.
			for j in range(objects.size()):

				# Nu comparăm obiectul cu el însuși.
				if i == j:
					continue

				var other_rect: Rect2 = get_layout_rect(
					objects[j],
					background_ratio
				)

				# Verificăm suprapunerea și păstrăm
				# o mică distanță între obiecte.
				if candidate_rect.grow(0.004).intersects(other_rect):
					can_enlarge = false
					break

			# Aplicăm mărirea numai dacă este validă.
			if can_enlarge:

				objects[i]["width"] = new_size.x
				objects[i]["position"] = candidate_rect.get_center()

				break
