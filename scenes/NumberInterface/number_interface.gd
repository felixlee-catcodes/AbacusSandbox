extends Control

const OPERATORS: String = "+-/*"
const NUMBERS: String = "0123456789"

@export var max_input_digits: int
@onready var display: Label = $CenterContainer/PanelContainer/VBoxContainer/Display
@onready var clear_del_button: Button = $CenterContainer/PanelContainer/VBoxContainer/CenterContainer/ButtonGrid/ClearOrDelete
@onready var submit: Button = $CenterContainer/PanelContainer/VBoxContainer/CenterContainer/ButtonGrid/Submit

var max_output: int
var current_input: String = "0"
var parsed_input: Array[InputUnit]

# TODO: connect to input button
func _ready() -> void:
	set_max_output()
	connect_to_button_signals()

func _input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.is_pressed() or event.is_echo():
		return
	
	if event.keycode == KEY_BACKSPACE:
		delete()
	
	if event.unicode == 0:
		return
	
	var character := String.chr(event.unicode)
	if character in OPERATORS or character in NUMBERS:
		update_input(String.chr(event.unicode))


func _process(_delta: float) -> void:
	if current_input.is_empty():
		current_input = '0'
	else:
		display.text = current_input


# TODO: use max_input_digits to set max_output
func set_max_output() -> void:
	pass

# TODO: connect to submit/equal button's pressed signal, passing current input
func connect_to_button_signals() -> void:
	for button in get_tree().get_nodes_in_group("InputDisplayButtons"):
		button.key_pressed.connect(_on_key_pressed)
	
	clear_del_button.pressed.connect(_on_delete_pressed)


func update_display() -> void:
	pass


# TODO: validate that the total sum/difference does not exceed limits
func validate_input() -> bool:
	return false


# TODO: convert display text to abacus-friendly format
# TODO: create custom data structure/object for abacus-friendly input
func format_input_for_number_processor(_input_string: String) -> void:
	pass


# TODO: on submit/enter/= pressed emit signal with display text
func submit_input() -> void:
	var is_valid_input = validate_input()
	
	if is_valid_input:
		format_input_for_number_processor(current_input)


func update_input(input_text: String) -> void:
	var last_input = current_input[-1]
	if current_input == '0' and input_text.is_valid_int():
		current_input = input_text
	
	elif last_input in OPERATORS and input_text in OPERATORS:
		current_input[-1] = input_text
	else:
		current_input += input_text


func _on_key_pressed(text: String) -> void:
	update_input(text)


func _on_delete_pressed() -> void:
	delete()


func delete() -> void:
	var current_input_array : PackedStringArray = current_input.split()
	current_input_array.remove_at(current_input_array.size() - 1)
	current_input = "".join(current_input_array)
