class_name RodState
extends RefCounted

const LOWER_BEAD_COUNT: int = 4
const TOP_BEAD_VALUE: int = 5

var _lower_active: Array[bool] = [false, false, false, false]
var _top_active: bool = false

func get_value() -> int:
	var value: int = TOP_BEAD_VALUE if _top_active else 0
	
	for active in _lower_active:
		if active:
			value += 1
	
	return value


func set_digit(value: int) -> bool:
	if value < 0 or value > 9:
		return false
	
	_top_active = value >= TOP_BEAD_VALUE
	
	# lower count is the remainder (%) of value/5
	var lower_count: int = value % TOP_BEAD_VALUE
	for i in range(LOWER_BEAD_COUNT):
		_lower_active[i] = i < lower_count
	
	return true


func toggle_lower_bead(index: int) -> bool:
	if index < 0 or index >= LOWER_BEAD_COUNT:
		return false
		
	var make_active: bool = not _lower_active[index]
	print("make active? ", make_active)
	
	# then iterate over subsequent indices for contiguous state changes
	for i in range(LOWER_BEAD_COUNT):
		if make_active:
			print(i, index)
			_lower_active[i] = i <= index
		elif i >= index:
				_lower_active[i] = false
	
	return true


func toggle_top_bead() -> void: 
	_top_active = not _top_active


func is_lower_bead_active(index: int) -> bool:
	if index < 0 or index >= LOWER_BEAD_COUNT:
		return false
	
	return _lower_active[index]


func is_top_bead_active() -> bool:
	return _top_active
