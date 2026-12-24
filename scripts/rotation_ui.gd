extends CanvasLayer

@onready var cube_container: SubViewportContainer = $CenterContainer/SubViewportContainer
@onready var cube_preview: Node3D = $CenterContainer/SubViewportContainer/SubViewport/PreviewCube

func apply_rotation(steps: int, dir: Vector2i) -> void:
	# Right-multiply => rotation is in LOCAL space of the body.
	cube_preview.quaternion = PhysicsGlobals.calculate_rotation(steps, dir)

func rotation_ui():
	var dir: Vector2i = Vector2i.ZERO
	
	if Input.is_action_just_pressed("toggle_back_face"):
		apply_rotation(2, Vector2i(1, 0))
	else:
		if Input.is_action_just_pressed("ui_right"):
			dir.x = 1
		elif Input.is_action_just_pressed("ui_left"):
			dir.x = -1
		elif Input.is_action_just_pressed("ui_up"):
			dir.y = -1
		elif Input.is_action_just_pressed("ui_down"):
			dir.y = 1
		
		apply_rotation(1, dir)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = PhysicsGlobals.is_rotation_mode_active

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	if Input.is_action_pressed("toggle_rotation_mode"):
		PhysicsGlobals.is_rotation_mode_active = true
		#print(PhysicsGlobals.is_rotation_mode_active)
	elif Input.is_action_just_released("toggle_rotation_mode"):
		PhysicsGlobals.is_rotation_mode_active = false
	
	visible = PhysicsGlobals.is_rotation_mode_active
	
	if PhysicsGlobals.is_rotation_mode_active:
		rotation_ui()
