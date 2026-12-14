class_name NumberProcessor
extends RefCounted

var input1: int
var input2: int

var inputs: Array[int]
var result: int

var phases: Array[Array]

# take in values:
func operate(input1, input2, inputs = []):
	pass


func split_number(num: int) -> Array[int]:
	if !num:
		return []
	
	var num_to_string = String.num_int64(num)
	var split_num: Array[int]
	
	if num_to_string.length() == 1:
		return [num_to_string]
	
	var num_str_to_array: Array[String] =num_to_string.split()
	
	for num_string in num_str_to_array:
		split_num.append(int(num_string))
		
	return split_num

func number_to_string(number: int) -> String:
	return String.num_int64(number)
