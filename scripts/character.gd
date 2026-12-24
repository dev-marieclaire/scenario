class_name MainCharacter
extends CharacterBody3D

# ********* #
# CONSTANTS #
# ********* #

# Physics constants
const SPEED = 20.0
const JUMP_VELOCITY = 4.5
const GRAVITY = 9.8 * 9.8

const DECELERATION := 32.0
const STOP_THRESHOLD := 0.5

# ********* #
# VARIABLES #
# ********* #

@onready var rotation_ui: CanvasLayer = $RotationUI
@onready var camera: Camera3D = $Camera3D
@onready var sprite: AnimatedSprite3D = $AnimatedSprite3D

func _ready() -> void:
	sprite.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	sprite.play("idle")

func apply_rotation(steps: int) -> void:
	# Right-multiply => rotation is in LOCAL space of the body.
	quaternion = PhysicsGlobals.get_normalized_rotation(steps)

func _apply_deceleration(delta: float, moving: bool) -> void:
	var horiz := Vector3(velocity.x, 0.0, velocity.z)
	if horiz.length() < STOP_THRESHOLD:
		velocity.x = 0.0
		velocity.z = 0.0
		return
	
	var new_len := maxf(horiz.length() - DECELERATION * delta, 0.0)
	horiz = horiz.normalized() * new_len
	velocity.x = horiz.x
	velocity.z = horiz.z

func _physics_process(delta: float) -> void:
	print(position)
	
	var down_dir: Vector3 = -global_transform.basis.y.normalized()
	up_direction = -down_dir
	
	if not is_on_floor():
		velocity += down_dir * GRAVITY * delta
	
	var dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	var moving: bool = not PhysicsGlobals.is_rotation_mode_active and dir != Vector2.ZERO
	
	# --- Movement in the character's own frame ---
	if moving:
		var b: Basis = global_transform.basis
		var right: Vector3 = b.x
		var forward: Vector3 = -b.z
		var move_dir: Vector3 = right * float(dir.x) + forward * float(-dir.y)
		velocity += move_dir * SPEED * delta
		
		if dir.x > 0:
			sprite.flip_h = true
			#sprite.play("walking")
		else:
			sprite.flip_h = false
			#sprite.play("walking")
	else:
		_apply_deceleration(delta, moving)
		sprite.play("idle")
	
	if Input.is_action_just_released("toggle_rotation_mode"):
		quaternion = PhysicsGlobals.current_rotation
	
	move_and_slide()
