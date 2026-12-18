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


func get_inputs() -> bool:
	if arrayed_input.is_empty():
		return false
	
	var input_a: PackedInt32Array
	var input_b: PackedInt32Array
	
	# 1st pass, no running total yet
	if running_total_over_rods.is_empty():
		input_a = arrayed_input.pop_front()
		input_b = arrayed_input.pop_front()
		current_rod_values = input_a
	
	else:
		input_a = running_total_over_rods
		input_b = arrayed_input.pop_front()
		
	process_input(input_a, input_b)
	
	return true

# will receive two number lists at a time
# it will iterate over the two lists, 
# passing coupled integers from each number to have an operation performed on them
# receiving a result object from execute_operation, 
# and passing that to another func to update the running totals on the rods
func process_input(input_a: PackedInt32Array, input_b: PackedInt32Array):
	
	var shorter_input: PackedInt32Array = input_a if input_a.size() <= input_b.size() else input_b
	var longer_input: PackedInt32Array = input_b if input_a.size() <= input_b.size() else input_a
	
	var _max_execution_count: int = shorter_input.size()
	var input_size_difference = longer_input.size() - shorter_input.size()
	
	for idx in range(input_a.size() - 1, 0, -1):
		var int_a: int = input_a[idx]
		var int_b: int = input_b[idx + input_size_difference] if input_b == longer_input else input_b[idx-input_size_difference]
		var result: OperationResult = execute_operation(int_a, int_b)
		
		# Question: how do i know which index to pass in?
		await update_rod_values(result.rod_value, idx)
		
		if result.carry_over:
			await carry_one()


func update_rod_values(value: int, target_rod_index: int):
	# might want to consider emitting a signal at some point in this function
	running_total_over_rods[target_rod_index] = value 
	return
	

func carry_one():
	pass

func execute_operation(int_a: int, int_b: int) -> OperationResult:

	var result: int

	match operation:
		Operation.ADDITION:
			result = int_a + int_b
		Operation.SUBTRACTION:
			result = int_a - int_b
	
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
