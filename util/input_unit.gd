class_name InputUnit
extends RefCounted

var number_set: Array[int]
var operation: Operations.Operation

func _init(numbers: Array[int],  op: Operations.Operation) -> void:
	number_set = numbers
	operation = op
