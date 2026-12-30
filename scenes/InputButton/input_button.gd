class_name InputButton
extends Button

signal key_pressed(key_text: String)
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed():
	key_pressed.emit(text)
