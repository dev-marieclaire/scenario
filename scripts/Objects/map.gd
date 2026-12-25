extends Node3D

@onready var plane: MeshInstance3D = $Plane

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("MAP body layer: ", plane.get_child(0).collision_layer, " mask: ",  plane.get_child(0).collision_mask)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
