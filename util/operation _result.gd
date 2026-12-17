class_name OperationResult
extends RefCounted

var rod_value: int
var carry_over: bool

func _init(rod_value_arg: int, carry_over_arg: bool) -> void:
	rod_value = rod_value_arg
	carry_over = carry_over_arg
