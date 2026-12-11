# GdUnit generated TestSuite
class_name RodStateTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# TestSuite generated from
const _source: String = 'res://scenes/RodUnit/rod.gd'

var rod: RodState

func before_test() -> void:
	rod = RodState.new()


func test_new_rod_returns_zero() -> void:
	var result: int = rod.get_value()
	assert_int(result).is_equal(0)


func test_target_bead_becomes_active_when_toggled() -> void:
	# when a the 1st bottom bead is toggled
	rod.toggle_lower_bead(0)
	
	# it's state becomes active
	var result = rod.is_lower_bead_active(0)
	
	assert_bool(result).is_true()


func test_toggling_first_and_second_beads_in_sequence_returns_rod_value_2() -> void:
	# when top 2 bottom beads toggled
	rod.toggle_lower_bead(0)
	rod.toggle_lower_bead(1)
	
	# rod returns a value of 2
	var result: int = rod.get_value()
	assert_int(result).is_equal(2)


func test_targeting_bottom_bead_returns_expected_value(index:int, value:int, _test_parameters := [
	[0, 1], 
	[1, 2], 
	[2, 3], 
	[3, 4]
])-> void:
	# when a bottom bead is targeted/toggled 
	rod.toggle_lower_bead(index)
	
	# the rod returns the expected value
	var result = rod.get_value()
	assert_int(result).is_equal(value)


func test_set_digit_for_nums_one_through_nine(value: int, _test_parameters := [[1], [2], [3], [4], [5], [6], [7], [8], [9]]) -> void:
	# setting a rod to a specific digit from 1-9
	rod.set_digit(value)
	
	# the rod's bead state reflects that same value
	var result: int = rod.get_value()
	assert_int(result).is_equal(value)


func test_set_digit() -> void:
	# given a single digit from 0-9, calling set digit on the rod
	rod.set_digit(9)
	
	# the rod will return the digit when get_value is called on it
	var result: int = rod.get_value()
	
	assert_int(result).is_equal(9)
	pass


func test_set_digit_resets_rod_value_to_zero() -> void:
	# given a rod with value set to 9
	rod.set_digit(9)
	
	# calling set_digit() with 0 as input
	rod.set_digit(0)
	
	# resets the rod to 0
	var result: int = rod.get_value()
	assert_int(result).is_equal(0)
