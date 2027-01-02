class_name InputParser
extends RefCounted

const SYMBOLS: String = "+-"
var parsed_input : Array[InputUnit]
var current_operator: Operations.Operation

# Example input: "12+3+5-6+7"
func parse_input(input: String) -> void:
	#var numbers: Array[int]
	var operator: Operations.Operation
	var input_unit: InputUnit = InputUnit.new()
	var number: String = ''
	
	for x in input:
		if x.is_valid_int():
			number += x
		elif x in SYMBOLS:
			match x:
				"+": operator = Operations.Operation.PLUS
				"-": operator = Operations.Operation.MINUS
			input_unit = set_number_and_operation(number, operator, input_unit)
			number = ''
	input_unit.append_int(number)
	parsed_input.append(input_unit)

func set_number_and_operation(num: String, op: Operations.Operation, _input_unit: InputUnit) -> InputUnit:
	if _input_unit.is_operator_set:
		# compare incoming operator to existing value
		if _input_unit.operation != op:
			_input_unit.append_int(num)
			parsed_input.append(_input_unit)
			
			# operations aren't the same, so create a new unit
			var new_unit = InputUnit.new()
			new_unit.operation = op
			return new_unit
			

	_input_unit.operation = op
	_input_unit.is_operator_set = true
	_input_unit.append_int(num)
	return _input_unit
