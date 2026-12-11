# GdUnit generated TestSuite
class_name RodStateTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# TestSuite generated from
const _source: String = 'res://scenes/RodUnit/rod.gd'

func test_new_rod_returns_zero() -> void:
	var new_rod: RodState = RodState.new()
	var result: int = new_rod.get_value()
	assert_int(result).is_equal(0)


func test_toggled_bead_becomes_active() -> void:
	var rod: RodState = RodState.new()
	# when a the 1st bottom bead is toggled
	rod.toggle_lower_bead(0)
	
	# it's state becomes active
	var result = rod.is_lower_bead_active(0)
	
	assert_bool(result).is_true()
