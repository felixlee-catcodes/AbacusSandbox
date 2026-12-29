extends Control

@export var max_input_digits: int
@onready var display: Label = $CenterContainer/PanelContainer/VBoxContainer/Display

var max_output: int

func _ready() -> void:
	set_max_output()


# TODO: use max_input_digits to set max_output
func set_max_output() -> void:
	pass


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
