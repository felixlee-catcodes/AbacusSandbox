class_name InputUnit
extends RefCounted

var number_set: Array[int] = []
var operation: Operations.Operation
var is_operator_set: bool = false


func append_int(number: String) -> void:
	number_set.append(number.to_int())

func set_operation(op: Operations.Operation) -> void:
	operation = op
