class_name OperationResult
extends RefCounted

var rod_value: int
var carry_over: bool

func _init(rod_value_arg: int) -> void:
	rod_value = set_rod_value(rod_value_arg)
	carry_over = is_carry_over(rod_value_arg)

func get_result():
	return [rod_value, carry_over]


func is_carry_over(value:int) -> bool:
	return true if value >= 10 || value < 0 else false


func set_rod_value(value: int) -> int:
	var _value: int = (
		value - 10 if value >= 10
		else 10 + value if value < 0
		else value
	)
	
	return _value
