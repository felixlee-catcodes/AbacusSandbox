class_name NumberProcessor
extends RefCounted

enum Operation {
	ADDITION, 
	SUBTRACTION,
	}

var arrayed_input: Array = []


func accept_input(numbers: PackedInt32Array, _operation: Operation) -> bool:
	
	var is_accepted_input: bool
	
	if numbers.size() < 2:
		is_accepted_input = false
		return is_accepted_input
	
	is_accepted_input = true
	
	for number in numbers:
		arrayed_input.append(split_number(number))
	
	print("arrayed ints: ", arrayed_input)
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
