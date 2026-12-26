extends Control

@onready var level_label = $VBoxContainer/Label

func _ready() -> void:
	level_label.text = "Level: " + str(LevelGlobals.current_scene)

func _on_previous_pressed() -> void:
	LevelGlobals.previous()

func _on_following_pressed() -> void:
	LevelGlobals.next()
