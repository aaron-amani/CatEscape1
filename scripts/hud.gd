
extends CanvasLayer
class_name RunnerHUD

signal start_requested
signal restart_requested
signal menu_requested
signal pause_requested
signal jump_requested

var score_label: Label
var record_label: Label
var danger_bar: ProgressBar

var overlay: ColorRect
var title_label: Label
var subtitle_label: Label
var result_label: Label

var primary_button: Button
var secondary_button: Button
var pause_button: Button
var jump_button: Button

var mode: String = "menu"


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	build_interface()


func build_interface() -> void:
	var root := Control.new()
	add_child(root)

	root.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	root.mouse_filter = Control.MOUSE_FILTER_IGNORE

	# Barre supérieure
	var top := ColorRect.new()
	top.color = Color("#192231e8")
	root.add_child(top)

	top.set_anchors_and_offsets_preset(
		Control.PRESET_TOP_WIDE
	)

	top.offset_bottom = 58

	score_label = create_label("Score : 0", 16)
	top.add_child(score_label)
	score_label.position = Vector2(12, 8)

	record_label = create_label("Record : 0", 12)
	top.add_child(record_label)
	record_label.position = Vector2(12, 30)
	record_label.modulate = Color("#f3cf75")

	var danger_title := create_label("DANGER", 11)
	top.add_child(danger_title)
	danger_title.position = Vector2(320, 8)

	danger_bar = ProgressBar.new()
	top.add_child(danger_bar)

	danger_bar.position = Vector2(320, 27)
	danger_bar.size = Vector2(240, 14)
	danger_bar.max_value = 100
	danger_bar.show_percentage = false

	pause_button = create_button("II")
	top.add_child(pause_button)

	pause_button.position = Vector2(586, 10)
	pause_button.size = Vector2(42, 38)

	pause_button.pressed.connect(
		func(): pause_requested.emit()
	)

	# Bouton tactile
	jump_button = create_button("SAUTER")
	root.add_child(jump_button)

	jump_button.set_anchors_and_offsets_preset(
		Control.PRESET_BOTTOM_RIGHT
	)

	jump_button.offset_left = -125
	jump_button.offset_top = -65
	jump_button.offset_right = -12
	jump_button.offset_bottom = -12

	jump_button.button_down.connect(
		func(): jump_requested.emit()
	)

	# Fond sombre des menus
	overlay = ColorRect.new()
	root.add_child(overlay)

	overlay.color = Color("#101724bb")

	overlay.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	var center := CenterContainer.new()
	overlay.add_child(center)

	center.set_anchors_and_offsets_preset(
		Control.PRESET_FULL_RECT
	)

	var panel := PanelContainer.new()
	center.add_child(panel)

	panel.custom_minimum_size = Vector2(310, 245)

	var panel_style := StyleBoxFlat.new()

	panel_style.bg_color = Color("#192231")
	panel_style.set_corner_radius_all(12)

	panel_style.content_margin_left = 22
	panel_style.content_margin_right = 22
	panel_style.content_margin_top = 18
	panel_style.content_margin_bottom = 18

	panel.add_theme_stylebox_override(
		"panel",
		panel_style
	)

	var box := VBoxContainer.new()
	panel.add_child(box)

	box.add_theme_constant_override(
		"separation",
		10
	)

	title_label = create_label("CAT ESCAPE", 30)
	box.add_child(title_label)

	title_label.horizontal_alignment = (
		HORIZONTAL_ALIGNMENT_CENTER
	)

	title_label.modulate = Color("#f0be65")

	subtitle_label = create_label("", 14)
	box.add_child(subtitle_label)

	subtitle_label.horizontal_alignment = (
		HORIZONTAL_ALIGNMENT_CENTER
	)

	result_label = create_label("", 18)
	box.add_child(result_label)

	result_label.horizontal_alignment = (
		HORIZONTAL_ALIGNMENT_CENTER
	)

	primary_button = create_button("JOUER")
	box.add_child(primary_button)

	primary_button.pressed.connect(
		_on_primary_pressed
	)

	secondary_button = create_button("MENU")
	box.add_child(secondary_button)

	secondary_button.pressed.connect(
		func(): menu_requested.emit()
	)


func create_label(
	content: String,
	font_size: int
) -> Label:

	var label := Label.new()

	label.text = content

	label.add_theme_font_size_override(
		"font_size",
		font_size
	)

	return label


func create_button(content: String) -> Button:
	var button := Button.new()

	button.text = content
	button.custom_minimum_size.y = 34

	button.add_theme_font_size_override(
		"font_size",
		15
	)

	var normal_style := StyleBoxFlat.new()
	normal_style.bg_color = Color("#344b60")
	normal_style.set_corner_radius_all(6)

	var hover_style := normal_style.duplicate() as StyleBoxFlat
	hover_style.bg_color = Color("#49677d")

	var pressed_style := normal_style.duplicate() as StyleBoxFlat
	pressed_style.bg_color = Color("#26394a")

	button.add_theme_stylebox_override(
		"normal", normal_style
	)

	button.add_theme_stylebox_override(
		"hover", hover_style
	)

	button.add_theme_stylebox_override(
		"pressed", pressed_style
	)

	return button


func update_stats(
	score: int,
	record: int,
	danger: float
) -> void:

	score_label.text = "Score : %06d" % score
	record_label.text = "Record : %06d" % record

	danger_bar.value = danger * 100.0

	if danger >= 0.65:
		danger_bar.modulate = Color("#ef6655")
	elif danger >= 0.30:
		danger_bar.modulate = Color("#f0be65")
	else:
		danger_bar.modulate = Color("#65ce91")


func show_menu(record: int) -> void:
	mode = "menu"

	overlay.show()
	jump_button.hide()
	pause_button.hide()

	title_label.text = "CAT ESCAPE"
	subtitle_label.text = "Échappe au pitbull !"
	result_label.text = "Record : %d" % record

	primary_button.text = "JOUER"

	secondary_button.hide()

	primary_button.grab_focus()


func show_game() -> void:
	mode = "game"

	overlay.hide()
	jump_button.show()
	pause_button.show()


func show_pause() -> void:
	mode = "pause"

	overlay.show()
	jump_button.hide()

	title_label.text = "PAUSE"
	subtitle_label.text = "Prêt à repartir ?"
	result_label.text = ""

	primary_button.text = "REPRENDRE"

	secondary_button.text = "MENU PRINCIPAL"
	secondary_button.show()

	primary_button.grab_focus()


func show_game_over(
	score: int,
	record: int,
	new_record: bool
) -> void:

	mode = "game_over"

	overlay.show()
	jump_button.hide()
	pause_button.hide()

	title_label.text = "GAME OVER"
	subtitle_label.text = "Le pitbull t'a rattrapé !"

	result_label.text = (
		"Score : %d\nRecord : %d" % [score, record]
	)

	if new_record:
		subtitle_label.text = "NOUVEAU RECORD !"

	primary_button.text = "REJOUER"

	secondary_button.text = "MENU PRINCIPAL"
	secondary_button.show()

	primary_button.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	if mode == "pause":
		if event.is_action_pressed("pause"):
			get_viewport().set_input_as_handled()
			pause_requested.emit()
			
func _on_primary_pressed() -> void:
	match mode:
		"menu":
			start_requested.emit()

		"pause":
			pause_requested.emit()

		"game_over":
			restart_requested.emit()
