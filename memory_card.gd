extends Control

signal card_flipped(card)

@onready var front: TextureRect = $Front
@onready var back: TextureRect = $Back

var card_id: int = -1

var is_flipped: bool = false
var is_matched: bool = false
var is_locked: bool = false

var _pending_texture: Texture2D = null

# VARIABILE NOI PENTRU ANIMAȚII

const FLIP_DURATION: float = 0.20

var is_animating: bool = false
var animation_tween: Tween


func _ready() -> void:

	front.mouse_filter = Control.MOUSE_FILTER_IGNORE
	back.mouse_filter = Control.MOUSE_FILTER_IGNORE

	if _pending_texture != null:
		front.texture = _pending_texture

	# La început nu folosim animație.
	show_back(false)


func _gui_input(event: InputEvent) -> void:

	if event is InputEventMouseButton:

		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			if not is_flipped and not is_matched and not is_locked and not is_animating:

				flip_card()
				card_flipped.emit(self)


func setup(id: int, texture: Texture2D) -> void:

	card_id = id

	if is_node_ready():
		front.texture = texture
	else:
		_pending_texture = texture


# ANIMAȚIA DE ÎNTOARCERE

func animate_flip(reveal: bool) -> void:

	if animation_tween != null:
		animation_tween.kill()

	is_animating = true

	front.pivot_offset = front.size / 2.0
	back.pivot_offset = back.size / 2.0

	var old_side: TextureRect = back if reveal else front
	var new_side: TextureRect = front if reveal else back

	old_side.scale = Vector2.ONE
	new_side.scale = Vector2(0.0, 1.0)

	old_side.rotation_degrees = 0.0
	new_side.rotation_degrees = 0.0

	old_side.show()
	new_side.hide()

	animation_tween = create_tween()

	animation_tween.set_trans(Tween.TRANS_SINE)
	animation_tween.set_ease(Tween.EASE_IN_OUT)

	animation_tween.tween_property(
		old_side,
		"scale:x",
		0.0,
		FLIP_DURATION / 2.0
	)

	animation_tween.tween_callback(old_side.hide)
	animation_tween.tween_callback(new_side.show)

	animation_tween.tween_property(
		new_side,
		"scale:x",
		1.0,
		FLIP_DURATION / 2.0
	)

	animation_tween.tween_callback(
		func():
			old_side.scale = Vector2.ONE
			is_animating = false
	)


func flip_card() -> void:

	if is_flipped or is_matched or is_animating:
		return

	is_flipped = true

	animate_flip(true)


func show_back(animated: bool = true) -> void:

	is_flipped = false

	if animated:
		animate_flip(false)
	else:

		if animation_tween != null:
			animation_tween.kill()

		is_animating = false

		front.scale = Vector2.ONE
		back.scale = Vector2.ONE

		front.rotation_degrees = 0.0
		back.rotation_degrees = 0.0

		front.visible = false
		back.visible = true


# ANIMAȚIA PENTRU PERECHEA CORECTĂ

func mark_matched() -> void:

	is_matched = true
	is_locked = true
	is_flipped = true

	if animation_tween != null:
		animation_tween.kill()

	front.visible = true
	back.visible = false

	front.scale = Vector2.ONE
	front.rotation_degrees = 0.0
	front.pivot_offset = front.size / 2.0

	var original_color: Color = front.modulate

	is_animating = true

	animation_tween = create_tween()

	animation_tween.set_trans(Tween.TRANS_SINE)
	animation_tween.set_ease(Tween.EASE_IN_OUT)

	# Mărim cartonașul.
	animation_tween.tween_property(
		front,
		"scale",
		Vector2(1.08, 1.08),
		0.15
	)

	# Adăugăm o nuanță verde.
	animation_tween.parallel().tween_property(
		front,
		"modulate",
		Color(0.75, 1.0, 0.75),
		0.15
	)

	# Revenim la dimensiunea inițială.
	animation_tween.tween_property(
		front,
		"scale",
		Vector2.ONE,
		0.15
	)

	animation_tween.parallel().tween_property(
		front,
		"modulate",
		original_color,
		0.15
	)

	animation_tween.tween_callback(
		func(): is_animating = false
	)


# ANIMAȚIA PENTRU PERECHEA GREȘITĂ

func animate_wrong_match() -> void:

	if animation_tween != null:
		animation_tween.kill()

	front.pivot_offset = front.size / 2.0

	front.scale = Vector2.ONE
	front.rotation_degrees = 0.0

	is_animating = true

	animation_tween = create_tween()

	animation_tween.tween_property(
		front, "rotation_degrees", -5.0, 0.05
	)

	animation_tween.tween_property(
		front, "rotation_degrees", 5.0, 0.05
	)

	animation_tween.tween_property(
		front, "rotation_degrees", -3.0, 0.05
	)

	animation_tween.tween_property(
		front, "rotation_degrees", 3.0, 0.05
	)

	animation_tween.tween_property(
		front, "rotation_degrees", 0.0, 0.05
	)

	animation_tween.tween_callback(
		func(): is_animating = false
	)
