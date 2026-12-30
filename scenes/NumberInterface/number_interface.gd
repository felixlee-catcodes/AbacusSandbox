extends Control

@export var max_input_digits: int
@onready var display: Label = $CenterContainer/PanelContainer/VBoxContainer/Display

var max_output: int
var current_input: String = ""

# TODO: connect to input button
func _ready() -> void:
	set_max_output()
	connect_to_button_signals()

# TODO: use max_input_digits to set max_output
func set_max_output() -> void:
	pass


func connect_to_button_signals() -> void:
	for button in get_tree().get_nodes_in_group("InputDisplayButtons"):
		button.key_pressed.connect(_on_key_pressed)


func update_display() -> void:
	pass


# TODO: validate that the total sum/difference does not exceed limits
func validate_input() -> bool:
	return false


# TODO: convert display text to abacus-friendly format
# TODO: create custom data structure/object for abacus-friendly input
func format_input() -> void:
	pass


# TODO: on submit/enter/= pressed emit signal with display text
func submit_input() -> void:
	var is_valid_input = validate_input()
	
	if is_valid_input:
		format_input()


func _on_key_pressed(text: String) -> void:
	current_input += text
	print(current_input)
	
