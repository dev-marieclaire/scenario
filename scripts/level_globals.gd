extends Node

var scenes = []
var total_scenes: int = 0
var current_scene: int = 0

# snnipet taken from
# https://forum.godotengine.org/t/how-to-get-all-tscn-files-from-a-folder-and-put-them-into-an-array-as-preload-file/82188/3
func dir_contents(path):
	var scene_loads = []
	var dir = DirAccess.open(path)
	if dir:
		dir.list_dir_begin()
		var file_name = dir.get_next()
		while file_name != "":
			if dir.current_is_dir():
				print("Found directory: " + file_name)
			else:
				print("File: " + file_name)
				if file_name.get_extension() == "tscn":
					var full_path = path.path_join(file_name)
					scene_loads.append(full_path)
			file_name = dir.get_next()
	else:
		print("An error occurred when trying to access the path.")

	return scene_loads

func previous():
	var aux = current_scene - 1
	if aux >= 0:
		get_tree().change_scene_to_file(scenes[aux])
	else:
		aux = total_scenes - 1
		get_tree().change_scene_to_file(scenes[aux])
	current_scene = aux

func next():
	var aux = (current_scene + 1) % total_scenes
	get_tree().change_scene_to_file(scenes[aux])
	current_scene = aux

func _ready() -> void:
	scenes = dir_contents("res://Resources/Scenes/")
	total_scenes = scenes.size()
