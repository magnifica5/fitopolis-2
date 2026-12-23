extends Control

# Referințe către cele două imagini.
@onready var original_picture = $MainLayout/Images/LeftContainer/OriginalPicture
@onready var modified_picture = $MainLayout/Images/RightContainer/ModifiedPicture

# Referințe către elementele interfeței.
@onready var level_label: Label = $MainLayout/TopBar/LevelLabel
@onready var differences_label: Label = $MainLayout/TopBar/DifferencesLabel
@onready var time_label: Label = $MainLayout/TopBar/TimeLabel
@onready var mistakes_label: Label = $MainLayout/TopBar/MistakesLabel
@onready var status_label: Label = $MainLayout/BottomBar/StatusLabel
@onready var next_level_button: Button = $MainLayout/BottomBar/NextLevelButton

# Referință către Timer.
@onready var level_timer: Timer = $LevelTimer

# Instanțele claselor care generează nivelurile.
var level_generator = DifferenceLevelGenerator.new()
var theme_catalog = DifferenceThemeCatalog.new()

# Informațiile despre nivelul curent.
var current_level: int = 96
var current_differences: Array[int] = []
var found_differences: Array[int] = []

# Variabile care rețin starea nivelului.
var level_completed: bool = false
var level_failed: bool = false

# Timpul rămas, exprimat în secunde.
var time_left: int = 0

# Numărul greșelilor pe care utilizatorul le mai poate face.
var mistakes_left: int = 0


func _ready():

	# Conectăm semnalele imaginilor.
	original_picture.picture_pressed.connect(_on_picture_pressed)
	modified_picture.picture_pressed.connect(_on_picture_pressed)

	# Conectăm semnalul butonului.
	next_level_button.pressed.connect(_on_next_level_pressed)

	# Timerul va emite semnalul timeout la fiecare secundă.
	level_timer.wait_time = 1.0
	level_timer.one_shot = false
	level_timer.timeout.connect(_on_timer_timeout)

	# Pornim primul nivel.
	start_level()


# Determină numărul diferențelor în funcție de nivel.
func get_difference_count() -> int:
	if current_level <= 5:
		return 2

	var count: int = 3 + floori((current_level - 6) / 10.0)

	return mini(count, 12)


# Determină timpul disponibil în funcție de numărul diferențelor.
# Determină timpul disponibil în funcție de numărul real
# al diferențelor generate pentru nivelul curent.
func get_time_limit() -> int:

	var count: int = current_differences.size()

	# Două diferențe: 30 de secunde.
	if count <= 2:
		return 30

	# Trei diferențe: 40 de secunde.
	elif count == 3:
		return 40

	# Patru diferențe: 45 de secunde.
	elif count == 4:
		return 45

	# Între cinci și opt diferențe: 60 de secunde.
	elif count <= 8:
		return 60

	# Între nouă și douăsprezece diferențe: 90 de secunde.
	else:
		return 90


# Determină numărul greșelilor permise.
func get_max_mistakes() -> int:

	# Adăugăm câte o greșeală permisă la fiecare 30 de niveluri.
	var count: int = 3 + floori((current_level - 1) / 30.0)

	# Nu permitem depășirea celor șase greșeli.
	return mini(count, 6)


# Pregătește un nivel nou sau reinițializează nivelul curent.
func start_level():

	# Oprim cronometrul nivelului anterior.
	level_timer.stop()

	# Resetăm progresul și starea nivelului.
	found_differences.clear()
	level_completed = false
	level_failed = false

	# Resetăm butonul și mesajul de stare.
	next_level_button.disabled = true
	next_level_button.text = "Nivelul următor"
	status_label.text = ""

	# Obținem configurația imaginii originale.
	var level_data: Dictionary = theme_catalog.get_level_data(current_level)

	var background_texture: Texture2D = level_data["background"]
	var objects: Array[Dictionary] = level_data["objects"]

	# Generăm diferențele nivelului.
	var result = level_generator.generate(
		objects,
		get_difference_count(),
		current_level
	)

	current_differences = result["difference_ids"]

	# Construim cele două imagini.
	original_picture.setup(background_texture, objects)
	modified_picture.setup(background_texture, result["objects"])

	# Inițializăm timpul și numărul greșelilor.
	time_left = get_time_limit()
	mistakes_left = get_max_mistakes()

	# Actualizăm interfața.
	update_ui()

	# Pornim cronometrul după pregătirea imaginilor.
	level_timer.start()


# Transformă un număr de secunde în formatul MM:SS.
func format_time(total_seconds: int) -> String:

	# Determinăm numărul minutelor întregi.
	var minutes: int = floori(total_seconds / 60.0)

	# Determinăm secundele rămase.
	var seconds: int = total_seconds % 60

	# Afișăm fiecare valoare folosind minimum două cifre.
	return "%02d:%02d" % [minutes, seconds]


# Actualizează informațiile afișate în interfață.
func update_ui():

	level_label.text = "Nivelul " + str(current_level)

	differences_label.text = "Diferențe: " \
		+ str(found_differences.size()) + "/" \
		+ str(current_differences.size())

	time_label.text = "Timp: " + format_time(time_left)

	mistakes_label.text = "Greșeli rămase: " + str(mistakes_left)


# Se execută la fiecare secundă cât timp Timerul este activ.
func _on_timer_timeout():

	# Nu modificăm timpul dacă nivelul s-a terminat deja.
	if level_completed or level_failed:
		return

	# Scădem o secundă, fără a ajunge la valori negative.
	time_left = maxi(0, time_left - 1)

	update_ui()

	# Verificăm dacă timpul a expirat.
	if time_left == 0:
		fail_level("Timpul a expirat!")


# Verifică poziția apăsată de utilizator.
func _on_picture_pressed(pressed_position: Vector2):

	# Blocăm interacțiunea dacă nivelul a fost terminat sau pierdut.
	if level_completed or level_failed:
		return

	# Parcurgem toate diferențele nivelului.
	for id in current_differences:

		var hit_rect: Rect2 = original_picture.get_object_rect(id)

		if hit_rect.has_point(pressed_position):

			# Ignorăm diferențele deja găsite.
			if found_differences.has(id):
				return

			# Înregistrăm diferența găsită.
			found_differences.append(id)

			# Desenăm marcajul în ambele imagini.
			original_picture.mark_difference(id, hit_rect)
			modified_picture.mark_difference(id, hit_rect)

			update_ui()

			# Verificăm dacă toate diferențele au fost găsite.
			if found_differences.size() == current_differences.size():
				complete_level()

			return

	# Dacă nu am găsit nicio diferență, apăsarea este greșită.
	register_mistake()


# Înregistrează o apăsare greșită.
func register_mistake():

	# Scădem numărul încercărilor disponibile.
	mistakes_left = maxi(0, mistakes_left - 1)

	update_ui()

	# Verificăm dacă utilizatorul mai are încercări.
	if mistakes_left == 0:
		fail_level("Ai rămas fără încercări!")


# Finalizează cu succes nivelul.
func complete_level():

	level_completed = true

	# Oprim cronometrul.
	level_timer.stop()

	# Afișăm mesajul de succes.
	status_label.text = "Nivel finalizat!"

	# Activăm butonul pentru următorul nivel.
	next_level_button.text = "Nivelul următor"
	next_level_button.disabled = false


# Gestionează pierderea nivelului.
func fail_level(reason: String):

	level_failed = true

	# Oprim cronometrul.
	level_timer.stop()

	# Afișăm motivul pierderii nivelului.
	status_label.text = reason

	# Permitem utilizatorului să reîncerce nivelul.
	next_level_button.text = "Încearcă din nou"
	next_level_button.disabled = false


# Gestionează apăsarea butonului de continuare.
func _on_next_level_pressed():

	# Dacă nivelul a fost câștigat, trecem la următorul.
	if level_completed:
		current_level += 1
		start_level()

	# Dacă nivelul a fost pierdut, reluăm același nivel.
	elif level_failed:
		start_level()
