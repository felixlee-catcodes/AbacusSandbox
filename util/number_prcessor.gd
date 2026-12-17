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
		
	execute_operation(input_a, input_b)
	
	return true


func execute_operation(input_a: PackedInt32Array, input_b: PackedInt32Array) -> OperationResult:
	# we want to know when we're done iterating over the shorter list of numbers,
	# bc that means there's no more operations except maybe a carry-over to perform
	# so we'll get a count of the shorter list's size, and use a counter to track when iteration is over
	var result: int
	var shorter_input: PackedInt32Array = input_a if input_a.size() <= input_b.size() else input_b
	var longer_input: PackedInt32Array = input_b if input_a.size() <= input_b.size() else input_a
	
	var max_execution_count: int = shorter_input.size()
	var input_size_difference = longer_input.size() - shorter_input.size()
	
	var place_counter = 0
	
	while place_counter < max_execution_count:
		
		# start looping over input_a in reverse:
		for idx in range(input_a.size(), 0, -1):
			var int_a: int = input_a[idx]
			var int_b: int = input_b[idx + input_size_difference] if input_b == longer_input else input_b[idx-input_size_difference]
			
			match operation:
				Operation.ADDITION:
					result = int_a + int_b
				Operation.SUBTRACTION:
					result = int_a - int_b
		
			place_counter += 1
	
	return OperationResult.new(result)


# accepts input and converts whole ints into arrays
# Q: what if down the line we want to change the operation (addition & subtraction)?
func accept_input(numbers: PackedInt32Array, _operation: Operation) -> bool:
	# TODO: add a validation check for if subtraction will result in a negative number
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
