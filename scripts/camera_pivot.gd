extends Node3D

@export var mouse_sensitivity: float = 0.0025
@export var min_pitch_deg: float = -90.0
@export var max_pitch_deg: float = 90.0
@export var invert_y: bool = false

@onready var pitch_node: Node3D = $CameraPitch
@onready var player: CharacterBody3D = get_parent() as CharacterBody3D

var _yaw: float = 0.0
var _pitch: float = deg_to_rad(-90.0)

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_yaw = 0.0
	_pitch = deg_to_rad(-90.0)
	rotation = Vector3(0, _yaw, 0)
	pitch_node.rotation = Vector3(_pitch, 0, 0)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			return
		if player and player.rotation_mode:
			return
		_yaw -= event.relative.x * mouse_sensitivity
		var pitch_delta: float = event.relative.y * mouse_sensitivity
		if invert_y:
			pitch_delta = -pitch_delta
		_pitch = clampf(_pitch - pitch_delta,
			deg_to_rad(min_pitch_deg), deg_to_rad(max_pitch_deg))
		rotation.y = _yaw
		pitch_node.rotation.x = _pitch

	elif event.is_action_pressed("ui_cancel"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
