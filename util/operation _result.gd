class_name OperationResult
extends RefCounted

var rod_value: int
var carry_over: bool

func _init(rod_value_arg: int) -> void:
	rod_value = rod_value_arg if rod_value_arg < 10 else rod_value_arg - 10
	carry_over = is_carry_over(rod_value_arg)


func is_carry_over(value:int) -> bool:
	return true if value >= 10 else false
