# GdUnit generated TestSuite
class_name RodStateTest
extends GdUnitTestSuite
@warning_ignore('unused_parameter')
@warning_ignore('return_value_discarded')

# TestSuite generated from
const _source: String = 'res://scenes/RodUnit/rod.gd'

var rod: RodState

func before() -> void:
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
