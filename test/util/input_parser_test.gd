# GdUnit generated TestSuite
class_name InputParserTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# TestSuite generated from
const _source: String = 'res://util/input_parser.gd'

var parser: InputParser = InputParser.new()

func test_parse_input_on_simplest_input() -> void:
	# given an input of "1+2"
	parser.parse_input("1+2")
	
	# expect parsed input_unit to contain: number_set = [1, 2], operation = Operations.Operation.PLUS
	var result = parser.parsed_input[0]
	var numbers = result.number_set
	
	assert_array(numbers).contains_exactly([1,2])
	assert(result.operation == Operations.Operation.PLUS)

func test_parse_input_on_multi_digit_input() -> void:
	# given input with 2 double-digit integers
	parser.parse_input("12+34+56")
	
	# expect input_unit's number set to be [12, 34]
	var result = parser.parsed_input[0]
	var number_set = result.number_set
	
	assert_array(number_set).contains_exactly([12, 34, 56])


func test_parsed_input_array_contains_correct_input_units() -> void:
	# given an input with different operations
	parser.parse_input("6+1-3-4+7+1-5")
	
	# parsed input array has size of two => [InputUnit, InputUnit]
	var result = parser.parsed_input
	assert_array(result).has_size(4)
