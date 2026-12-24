extends Node

## CONSTANTS

const STRAIGHT_ANGLE: float = PI
const RIGHT_ANGLE: float = PI / 2.0 # 90ª degrees

const LOCAL_X: Vector3 = Vector3(1, 0, 0)
const LOCAL_Y: Vector3 = Vector3(0, 1, 0)
const LOCAL_Z: Vector3 = Vector3(0, 0, 1)

const Q_PITCH_UP   := Quaternion(LOCAL_X, RIGHT_ANGLE)
const Q_PITCH_DOWN := Quaternion(LOCAL_X, -RIGHT_ANGLE)
const Q_YAW_RIGHT  := Quaternion(LOCAL_Z, RIGHT_ANGLE)
const Q_YAW_LEFT   := Quaternion(LOCAL_Z, -RIGHT_ANGLE)
const Q_FLIP_180   := Quaternion(LOCAL_X, STRAIGHT_ANGLE)

# Rotation mapping
const ROTATION_MAP := {
	"ui_right": Q_YAW_RIGHT,
	"ui_left": Q_YAW_LEFT,
	"ui_up": Q_PITCH_UP,
	"ui_down": Q_PITCH_DOWN,
	"toggle_back_face": Q_FLIP_180,
}

## VARIABLES
var is_rotation_mode_active: bool = false
var current_rotation: Quaternion = Quaternion.IDENTITY

signal got_rotated

func calculate_rotation(steps: int, direction: Vector2i) -> Quaternion:
	if direction == Vector2i.ZERO:
		return current_rotation
	
	var difference: Quaternion = current_rotation
	var length: float = RIGHT_ANGLE * steps
	
	if steps > 1:
		difference = Quaternion(LOCAL_X, STRAIGHT_ANGLE)
		emit_signal("got_rotated")
	else:
		# RAW_QUATERNION.component = (affected_axis, distance)
		# unfortunately, for the moment it will make a single movement at once, so no diagonals supported
		if direction.x != 0:
			difference = Quaternion(LOCAL_Z, direction.x * length)
		elif direction.y != 0:
			difference = Quaternion(LOCAL_X, -direction.y * length)
		
		#print(difference)
		current_rotation = (current_rotation * difference).normalized()
		emit_signal("got_rotated")
	
	return current_rotation

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
