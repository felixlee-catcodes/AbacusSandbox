class_name NumberProcessor
extends RefCounted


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
