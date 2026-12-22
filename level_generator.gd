extends RefCounted
# este un obiect care se sterge din memorie dupa ce nu mai am referinta la el
class_name DifferenceLevelGenerator
# scriu sub forma de clasa (se apeleaza mai usor)
func generate(
	original_objects: Array[Dictionary],
	difference_count: int,
	level_number: int
) -> Dictionary:
# lista cu obiectele originale
# nr de diferente si nivelul la care sunt
	var rng = RandomNumberGenerator.new()
	# face un generator random nou
	rng.seed = hash("fitopolis_difference_" + str(level_number))
	# ii atribuie seed textul fitopolis_difference+level_number sub forma de numar
	# astfel, seed ul (valoarea de inceput a functiei care genereaza random) va fi aceeasi daca copilul redeschide nivelul
	# si astfel nivelul va arata mereu la fel
	var modified_objects: Array[Dictionary] = original_objects.duplicate(true)
	var available_indices: Array[int] = []
	var difference_ids: Array[int] = []
	# obiectele modificate, cele ce pot fi modificate si id urile cu diferente
	for i in range(original_objects.size()):
		available_indices.append(i)

	var actual_count = clampi(
		difference_count, 0, available_indices.size()
	)
	# asa e cu clampi
	#if difference_count < 0:
		#actual_count = 0
	#elif difference_count > available_indices.size():
		#actual_count = available_indices.size()
	#else:
		#actual_count = difference_count
	for i in range(actual_count):
		var random_index = rng.randi_range(0, available_indices.size() - 1)
		var object_index: int = available_indices.pop_at(random_index)

		var data: Dictionary = modified_objects[object_index]

		var change_type = rng.randi_range(0, 2)

		match change_type:
			0:
				data["visible"] = false

			1:
				data["width"] *= 0.65

			2:
				data["modulate"] = Color(0.55, 0.75, 1.0)

		difference_ids.append(data["id"])

	return {
		"objects": modified_objects,
		"difference_ids": difference_ids
	}
