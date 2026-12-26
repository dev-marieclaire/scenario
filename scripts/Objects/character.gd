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
@onready var sprite: AnimatedSprite3D = $Sprites

@onready var world: WorldEnvironment = get_parent()

func _ready() -> void:
	#print("PLAYER mask: ", collision_mask, " layer: ", collision_layer)
	sprite.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	sprite.play("idle")
	
	max_slides = 12
	floor_snap_length = 0.15
	safe_margin = 0.02
	floor_max_angle = deg_to_rad(46.0)

func apply_rotation(steps: int) -> void:
	quaternion = PhysicsGlobals.get_normalized_rotation(steps)

func _apply_deceleration(delta: float) -> void:
	var up := global_transform.basis.y.normalized()
	var horiz := velocity - up * velocity.dot(up)
	
	if horiz.length() < STOP_THRESHOLD:
		velocity -= horiz
		return
	
	var new_len := maxf(horiz.length() - DECELERATION * delta, 0.0)
	velocity -= horiz - horiz.normalized() * new_len

func _physics_process(delta: float) -> void:
	if Input.is_action_just_released("toggle_rotation_mode"):
		quaternion = PhysicsGlobals.current_rotation

	var down_dir: Vector3 = -global_transform.basis.y.normalized()
	up_direction = -down_dir

	if not is_on_floor():
		velocity += down_dir * GRAVITY * delta

	var dir: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var moving: bool = not PhysicsGlobals.is_rotation_mode_active and dir != Vector2.ZERO

	if moving:
		var b: Basis = global_transform.basis
		var right: Vector3 = b.x.normalized()
		var forward: Vector3 = -b.z.normalized()
		var move_dir: Vector3 = (right * float(dir.x) + forward * float(-dir.y)).normalized()
		velocity += move_dir * SPEED * delta

		sprite.flip_h = dir.x > 0
	else:
		_apply_deceleration(delta)
		sprite.play("idle")
	
	move_and_slide()
