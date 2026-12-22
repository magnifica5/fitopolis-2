extends Control

@onready var grid_container: GridContainer = $GridContainer

@export var cell_size: int = 80
@export var font_size: int = 35

# Numărul de celule completate inițial
@export_range(17, 81) var clues_count: int = 40

# Culorile textului
@export var correct_color: Color = Color.WHITE
@export var incorrect_color: Color = Color.RED

# Culorile fundalului
@export var selected_color: Color = Color("#70621c")
@export var correct_bg_color: Color = Color("#205c38")
@export var incorrect_bg_color: Color = Color("#591f26")
@export var empty_bg_color: Color = Color("#191919")
@export var fixed_bg_color: Color = Color("#101010")

# Aspectul marginilor
@export var border_color: Color = Color.WHITE
@export var thin_border: int = 1
@export var thick_border: int = 4

# Tabla modificată de jucător
var board_data = []

# Tabla oferită inițial jucătorului
var starting_board = []

# Tabla completă, care conține soluția corectă
var solution_board = []

# Celula selectată de jucător
var selected_cell: Button = null
var selected_index: int = -1

# 0 = jocul nu este finalizat
# 1 = jocul este finalizat corect
var game_completed: int = 0


func _ready() -> void:

	grid_container.columns = 9

	# Eliminăm spațiile dintre celule
	grid_container.add_theme_constant_override("h_separation", 0)
	grid_container.add_theme_constant_override("v_separation", 0)

	board_data.resize(81)
	board_data.fill(0)

	generate_starting_board()
	create_board()
	check_completion()


# GENERAREA TABLEI INIȚIALE

func generate_starting_board():

	starting_board.resize(81)
	starting_board.fill(0)

	# Generăm tabla completă
	generate_full_board(starting_board)

	# Salvăm o copie a soluției corecte
	solution_board = starting_board.duplicate()

	# Amestecăm indicii celulelor
	var positions = range(81)
	positions.shuffle()

	# Numărul de celule completate
	var remaining = 81

	for index in positions:

		# Verificăm dacă am eliminat suficiente numere
		if remaining <= clues_count:
			break

		# Salvăm numărul înainte de eliminarea sa
		var previous_number = starting_board[index]

		starting_board[index] = 0

		# Verificăm dacă tabla are o singură soluție
		if count_solutions(starting_board) == 1:

			remaining -= 1

		else:

			# Restaurăm numărul eliminat
			starting_board[index] = previous_number


# VERIFICAREA VALIDITĂȚII UNUI NUMĂR

func is_valid(board: Array, index: int, number: int) -> bool:

	# Determinăm linia și coloana celulei
	var row = floori(index / 9.0)
	var column = index % 9

	# Verificăm linia
	for i in range(9):

		if board[row * 9 + i] == number:
			return false

	# Verificăm coloana
	for i in range(9):

		if board[i * 9 + column] == number:
			return false

	# Determinăm începutul pătratului 3x3
	var start_row = row - row % 3
	var start_column = column - column % 3

	# Verificăm pătratul 3x3
	for i in range(3):

		for j in range(3):

			if board[(start_row + i) * 9 + start_column + j] == number:
				return false

	return true


# GENERAREA TABLEI COMPLETE PRIN BACKTRACKING

func generate_full_board(board: Array) -> bool:

	# Căutăm prima celulă necompletată
	var index = board.find(0)

	# Dacă nu mai avem celule libere, tabla este completă
	if index == -1:
		return true

	# Amestecăm numerele de la 1 la 9
	var numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9]
	numbers.shuffle()

	for number in numbers:

		if is_valid(board, index, number):

			board[index] = number

			# Încercăm să completăm restul tablei
			if generate_full_board(board):
				return true

			# Revenirea specifică backtrackingului
			board[index] = 0

	return false


# DETERMINAREA NUMĂRULUI DE SOLUȚII

func count_solutions(board: Array) -> int:

	# Căutăm prima celulă necompletată
	var index = board.find(0)

	# Dacă tabla este completă, am găsit o soluție
	if index == -1:
		return 1

	var count = 0

	for number in range(1, 10):

		if is_valid(board, index, number):

			board[index] = number

			# Adunăm soluțiile găsite recursiv
			count += count_solutions(board)

			# Restaurăm celula
			board[index] = 0

			# Nu ne interesează mai mult de două soluții
			if count >= 2:
				return 2

	return count


# CREAREA INTERFEȚEI TABLEI

func create_board():

	for i in range(81):

		var btn = Button.new()

		# Salvăm indexul celulei în buton
		btn.set_meta("board_index", i)

		# Blocăm celulele completate inițial
		if starting_board[i] != 0:

			btn.text = str(starting_board[i])
			btn.disabled = true

		# Salvăm valoarea inițială
		board_data[i] = starting_board[i]

		# Dimensiunea celulei
		btn.custom_minimum_size = Vector2(cell_size, cell_size)

		# Dimensiunea fontului
		btn.add_theme_font_size_override("font_size", font_size)

		# Aplicăm fundalul și marginile celulei
		if starting_board[i] != 0:

			set_cell_background(btn, fixed_bg_color)

		else:

			set_cell_background(btn, empty_bg_color)

		# Conectăm semnalul pressed
		btn.pressed.connect(on_pressed_selected_cell.bind(btn, i))

		# Adăugăm butonul în GridContainer
		grid_container.add_child(btn)


# SELECTAREA UNEI CELULE

func on_pressed_selected_cell(btn: Button, index: int):

	# Nu mai permitem selectarea după câștigarea jocului
	if game_completed == 1:
		return

	# Restaurăm fundalul celulei selectate anterior
	if selected_cell != null:

		# Dacă celula anterioară este goală
		if board_data[selected_index] == 0:

			reset_cell_background(selected_cell)

		# Dacă numărul introdus anterior este corect
		elif board_data[selected_index] == solution_board[selected_index]:

			set_cell_background(selected_cell, correct_bg_color)

		# Dacă numărul introdus anterior este greșit
		else:

			set_cell_background(selected_cell, incorrect_bg_color)

	# Salvăm noua celulă selectată
	selected_cell = btn
	selected_index = index

	# Evidențiem noua celulă selectată
	set_cell_background(selected_cell, selected_color)

	print("Button selected: ", index)


# INTRODUCEREA UNUI NUMĂR

func set_number(number: int):

	# Nu mai permitem modificări după câștigarea jocului
	if game_completed == 1:
		return

	# Verificăm dacă există o celulă selectată
	if selected_cell == null:
		return

	# Verificăm dacă numărul este cuprins între 1 și 9
	if number < 1 or number > 9:
		return

	# Afișăm numărul în celulă
	selected_cell.text = str(number)

	# Actualizăm tabla jucătorului
	board_data[selected_index] = number

	# Verificăm dacă numărul introdus este corect
	if number == solution_board[selected_index]:

		set_cell_color(selected_cell, correct_color)
		set_cell_background(selected_cell, correct_bg_color)

		print("Correct number!")

	else:

		set_cell_color(selected_cell, incorrect_color)
		set_cell_background(selected_cell, incorrect_bg_color)

		print("Incorrect number!")

	# Verificăm dacă jucătorul a finalizat Sudoku-ul
	check_completion()


# MODIFICAREA CULORII TEXTULUI

func set_cell_color(btn: Button, color: Color):

	btn.add_theme_color_override("font_color", color)
	btn.add_theme_color_override("font_hover_color", color)
	btn.add_theme_color_override("font_pressed_color", color)
	btn.add_theme_color_override("font_focus_color", color)
	btn.add_theme_color_override("font_hover_pressed_color", color)


# MODIFICAREA FUNDALULUI ȘI A MARGINILOR

func set_cell_background(btn: Button, color: Color):

	# Obținem indexul celulei
	var index = int(btn.get_meta("board_index"))

	# Determinăm linia și coloana celulei
	var row = floori(index / 9.0)
	var column = index % 9

	# Creăm stilul celulei
	var style = StyleBoxFlat.new()

	# Setăm culoarea fundalului
	style.bg_color = color

	# Setăm culoarea marginilor
	style.border_color = border_color

	# Marginile obișnuite dintre celule
	style.border_width_left = thin_border
	style.border_width_top = thin_border

	# Evităm suprapunerea marginilor vecine
	style.border_width_right = 0
	style.border_width_bottom = 0

	# Margine verticală groasă la fiecare 3 coloane
	if column % 3 == 0:

		style.border_width_left = thick_border

	# Margine orizontală groasă la fiecare 3 linii
	if row % 3 == 0:

		style.border_width_top = thick_border

	# Marginea exterioară din dreapta
	if column == 8:

		style.border_width_right = thick_border

	# Marginea exterioară de jos
	if row == 8:

		style.border_width_bottom = thick_border

	# Menținem textul centrat în celulă
	style.content_margin_left = 0
	style.content_margin_right = 0
	style.content_margin_top = 0
	style.content_margin_bottom = 0

	# Aplicăm stilul pentru toate stările relevante
	btn.add_theme_stylebox_override("normal", style)
	btn.add_theme_stylebox_override("hover", style)
	btn.add_theme_stylebox_override("pressed", style)
	btn.add_theme_stylebox_override("disabled", style)


# RESTAURAREA FUNDALULUI INIȚIAL

func reset_cell_background(btn: Button):

	# Restaurăm fundalul fără să eliminăm marginile
	set_cell_background(btn, empty_bg_color)


# VERIFICAREA FINALIZĂRII JOCULUI

func check_completion():

	# Comparăm tabla jucătorului cu soluția corectă
	if board_data == solution_board:

		game_completed = 1

		print("Sudoku completed!")
		print("Game completed: ", game_completed)

	else:

		game_completed = 0
