extends Node2D

# Scena jocului de memorie.
@export_file("*.tscn") var memory_scene_path: String = "res://memory_game.tscn"

# Protecție împotriva apăsărilor repetate.
var _opening_memory: bool = false


func _ready() -> void:
	var memory_button: TextureButton = $CanvasLayer/Memorie

	# În scena actuală, butonul este ascuns.
	# Îl afișăm și îl poziționăm în centrul ecranului.
	memory_button.show()
	memory_button.tooltip_text = "Joc de memorie"

	memory_button.pressed.connect(_on_memory_pressed)


func _on_memory_pressed() -> void:
	if _opening_memory:
		return

	_opening_memory = true

	var error: Error = get_tree().change_scene_to_file(memory_scene_path)

	if error != OK:
		# Permitem o nouă încercare dacă deschiderea a eșuat.
		_opening_memory = false
		push_error(
			"Jocul nu a putut fi deschis: " + error_string(error)
		)


func _on_differences() -> void:
	get_tree().change_scene_to_file("res://difference_game.tscn")


func _sudoku() -> void:
	get_tree().change_scene_to_file("res://game.tscn")
