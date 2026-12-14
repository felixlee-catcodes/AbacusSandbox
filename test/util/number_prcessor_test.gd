# GdUnit generated TestSuite
class_name NumberPrcessorTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# TestSuite generated from
const _source: String = 'res://util/number_prcessor.gd'

var num_processor: NumberProcessor

func before_test() -> void:
	num_processor = NumberProcessor.new()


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


#func test_split_number_returns_single_digit_array() -> void:
#	# passing a single digit int into split_number
#	var single_digit: int = 1
#	
#	var result = num_processor.split_number(single_digit)
#	
#	assert_array(result).contains_exactly([1])
