# GdUnit generated TestSuite
class_name NumberPrcessorTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# TestSuite generated from
const _source: String = 'res://util/number_prcessor.gd'

var num_processor: NumberProcessor

func before_test() -> void:
	num_processor = NumberProcessor.new(4)


#region number_to_string tests
func test_number_to_string_does_not_return_null_with_valid_input() -> void:
	# given valid input
	var input: int = 7
	
	# passing it into number_to_string
	var result = num_processor.number_to_string(input)
	
	# does not return null
	assert_str(result).is_not_null()


func test_number_to_string_returns_number_as_string(num_in: int, str_out: String, _test_parameters:= [[1, '1'], [12, '12'], [123, '123']]) -> void:
	# given an integer
	var number = num_in
	
	# passing that integer into number_to_string
	var result: String = num_processor.number_to_string(number)
	
	# result is a string of the input number
	assert_str(result).is_equal(str_out)
#endregion

#region split_number method tests
func test_split_number_returns_array_of_ints() -> void:
	# given in input integer
	var input_int: int = 7
	
	# passing it into split_number
	var result = num_processor.split_number(input_int)
	
	# outputs an array with length...
	assert_array(result).is_not_empty()


func test_split_number_elements_match_length(number: int, digit_count: int, _test_parameters := [ [1, 1], [23, 2], [456, 3]]) -> void:
	# given inputs of varying length
	var input: int = number
	
	# passing them into the function
	var result = num_processor.split_number(input)
	
	# the length of each number array matches the number of digits
	assert_array(result).has_size(digit_count)


func test_split_number_elements_retain_input_order(input: int, output: Array[int], _test_parameters := [[321, [3, 2, 1]], [4404, [4, 4, 0, 4]], [5678901, [5,6,7,8,9,0,1]]]) -> void:
	# passing a number into split_number
	var result = num_processor.split_number(input)
	
	# retains the order of digits in the output array
	assert_array(result).contains_exactly(output)
	assert_array(result).contains_same_exactly(output)
#endregion

#region accepting/processing input tests
func test_accept_input_returns_false_when_not_enough_ints_passed() -> void:
	# passing only one number into accept input
	var result: bool = num_processor.accept_input([1], NumberProcessor.Operation.ADDITION)
	
	# returns false
	assert_bool(result).is_false()

func test_accept_input_creates_array_of_split_numbers_and_size_matches_number_of_inputs()-> void:
	# given a valid array of integer inputs
	var int_array: PackedInt32Array = [12, 23, 34]
	num_processor.accept_input(int_array, NumberProcessor.Operation.ADDITION)
	
	# an array of the split ints is populated
	var result: PackedInt32Array = num_processor.arrayed_input
	assert_array(result).is_not_empty()
	
	# and its size matched the # of original inputs
	assert_array(result).has_size(int_array.size())
#endregion

#region prepare_input tests
func test_prepare_inputs_method_modify_array_of_inputs() -> void:
	# given an array of  valid inputs
	num_processor.accept_input([123, 456, 789], NumberProcessor.Operation.ADDITION)
	
	# after preparing the initial 2 inputs
	num_processor.get_inputs()
	
	# those inputs are popped from the array
	var result = num_processor.arrayed_input
	assert_array(result).not_contains([[1, 2, 3], [4, 5, 6]])
#endregion

#region execute_operation method tests
func test_process_inputs_updates_running_rods_totals_for_addition(input: PackedInt32Array, output: PackedInt32Array, _test_parameters := [
	[[11, 5], [0, 0, 1, 6]],
	[[5, 11], [0, 0, 1, 6]], 
	[[111, 55],[0, 1, 6, 6]],
	[[52, 205],[0, 2, 5, 7]],
	[[135, 101],[0, 2, 3, 6]],
]) -> void:
	# passing two valid inputs into the number processor
	num_processor.accept_input(input, NumberProcessor.Operation.ADDITION)
	
	# and  after getting and processing the inputs
	num_processor.get_inputs()
	
	# the running total on the rods reflects the operation performed
	var result = num_processor.running_total_over_rods
	
	assert_array(result).contains_exactly(output)


func test_process_inputs_updates_running_totals_when_there_is_addition_carry_over(input: PackedInt32Array, output: PackedInt32Array, _test_parameters := [
	[[11, 9], [0, 0, 2, 0]],
	[[7, 7], [0, 0, 1, 4]], 
	[[37, 37], [0, 0, 7, 4]],
	[[1, 99],[0, 1, 0, 0]]
]) -> void:
	# passing two valid inputs which will require a carry over
	num_processor.accept_input(input, NumberProcessor.Operation.ADDITION)
	
	# and  after getting and processing the inputs
	num_processor.get_inputs()
	
	# the running total on the rods reflects the operation performed
	var result = num_processor.running_total_over_rods
	
	assert_array(result).contains_exactly(output)


func test_carrying_one_over_multiple_rods() -> void:
	# given two valid inputs, whose sum will require multiple carrying over
	num_processor.accept_input([99, 1], NumberProcessor.Operation.ADDITION)
	
	num_processor.get_inputs()
	
	# running total accurately reflects the carried digit(s)
	var result = num_processor.running_total_over_rods
	
	assert_array(result).contains_exactly([0, 1, 0, 0])
#endregion
