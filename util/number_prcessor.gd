class_name NumberProcessor
extends RefCounted

enum Operation {
	ADDITION, 
	SUBTRACTION,
	}

var arrayed_input: Array = []
var current_rod_values: PackedInt32Array = []
var running_total_over_rods: PackedInt32Array = []
var operation: Operation

func prepare_inputs() -> bool:
	if arrayed_input.is_empty():
		return false
	
	var input_a: PackedInt32Array
	var input_b: PackedInt32Array
	
	# 1st pass, no running total yet
	if running_total_over_rods.is_empty():
		input_a = arrayed_input.pop_front()
		input_b = arrayed_input.pop_front()
	
	else:
		input_a = running_total_over_rods
		input_b = arrayed_input.pop_front()
		
	return execute_operation(input_a, input_b)


func execute_operation(_input_a: PackedInt32Array, _input_b: PackedInt32Array) -> bool:
	return false


# accepts input and converts whole ints into arrays
# Q: what if down the line we want to change the operation (addition & subtraction)?
func accept_input(numbers: PackedInt32Array, _operation: Operation) -> bool:
	
	var is_accepted_input: bool
	
	if numbers.size() < 2:
		is_accepted_input = false
		return is_accepted_input
	
	is_accepted_input = true
	
	for number in numbers:
		arrayed_input.append(split_number(number))
	
	operation = _operation
	
	return is_accepted_input


func split_number(num: int) -> Array[int]:
	if !num:
		return []
	
	var num_array: Array[int]
	var num_string: String = number_to_string(num)
	
	var number_string_array := num_string.split()
	
	for num_str in number_string_array:
		num_array.append(int(num_str))
	
	return num_array


func number_to_string(number: int) -> String:
	return String.num_int64(number)
