class_name Bead
extends Node2D

signal BeadTouched(bead: Bead)

@export var bead_value: BeadValue = BeadValue.ONE
@export var bead_order: BeadOrder = BeadOrder.FIRST

enum BeadValue {ONE = 1, FIVE = 5}
enum BeadOrder {FIRST = 1, SECOND = 2, THIRD = 3, FOURTH = 4, TOP = 5}
var isActive:bool = false

const MOVE_DIST: float = 77.0

# toggle a bead up or down based on it's state and value
func toggle_bead():
	isActive = !isActive
	var currentPosition: Vector2 = position
	
	if bead_value == BeadValue.FIVE:
		currentPosition.y += MOVE_DIST if isActive else -MOVE_DIST
	else:
		currentPosition.y += -MOVE_DIST if isActive else MOVE_DIST
	
	position = currentPosition

# listen for click on a specific bead, signal to the Rod that it needs to be toggled
func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_pressed():
		BeadTouched.emit(self)
