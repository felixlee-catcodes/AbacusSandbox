extends Control

@export var max_input_digits: int
@onready var display: Label = $CenterContainer/PanelContainer/VBoxContainer/Display
@onready var clear_del_button: Button = $CenterContainer/PanelContainer/VBoxContainer/CenterContainer/ButtonGrid/ClearOrDelete

var max_output: int
var current_input: String = ""

# TODO: connect to input button
func _ready() -> void:
	set_max_output()
	connect_to_button_signals()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("delete_key"):
		delete()


func _process(_delta: float) -> void:
	if current_input.is_empty():
		display.text = '0'
	else:
		display.text = current_input


# TODO: use max_input_digits to set max_output
func set_max_output() -> void:
	pass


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
func format_input_for_number_processor() -> void:
	pass


# TODO: on submit/enter/= pressed emit signal with display text
func submit_input() -> void:
	var is_valid_input = validate_input()
	
	if is_valid_input:
		format_input_for_number_processor()


func _on_key_pressed(text: String) -> void:
	current_input += text


func _on_delete_pressed() -> void:
	delete()


func delete() -> void:
	var current_input_array : PackedStringArray = current_input.split()
	current_input_array.remove_at(current_input_array.size() - 1)
	current_input = "".join(current_input_array)
