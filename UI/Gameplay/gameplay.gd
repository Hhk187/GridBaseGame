extends Control

@onready var button_container: HBoxContainer = $CenterContainer/PanelContainer/MarginContainer/HBoxContainer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var indx = 0
	for button : Button in button_container.get_children():
		button.pressed.connect(GameController.set_structre_selected.bind(indx))
		indx += 1
