@tool
extends EditorScript
class_name InitProject

const FOLDERS = [
	"Scripts",
	"Data",
	"Scenes",
	"Assets",
	"BaseScenes",
	"Data",
	"Singlton"
]

func _run() -> void:
	print("Creating Files....")
	
	var current_folders = DirAccess.get_directories_at("res://")
	for folder in FOLDERS:
		if folder in current_folders: continue
		DirAccess.make_dir_absolute("res://%s" % folder)
	
