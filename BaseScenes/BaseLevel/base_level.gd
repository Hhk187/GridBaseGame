extends Node2D

@onready var terrain: TileMapLayer = $Terrain
@onready var hollowgram: Hollowgram = $Hollowgram
@onready var structres: TileMapLayer = $Structres

# TODO:
# - switch between building
# - able to delete said building

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var map_coord := structres.local_to_map(get_global_mouse_position())
	hollowgram.preview(map_coord, Vector2i(GameController.mouse_structre_selected, 0))
	hollowgram.set_color(
		Hollowgram.RED if is_overlap_structre(map_coord) else Hollowgram.BLUE
			)
	
	if Input.is_action_pressed("play_place"):
		structres.set_cell(map_coord, 1, Vector2i(GameController.mouse_structre_selected, 0))



func is_overlap_structre(map_coord : Vector2i) -> bool:
	var used_cells := structres.get_used_cells()
	if map_coord in used_cells: return true
	for coord in structres.get_used_cells():
		if coord + Vector2i(1, 0) == map_coord: return true
		if coord + Vector2i(1, 1) == map_coord: return true
		if coord + Vector2i(0, 1) == map_coord: return true
		if coord + Vector2i(-1, 0) == map_coord: return true
		if coord + Vector2i(-1, -1) == map_coord: return true
		if coord + Vector2i(0, -1) == map_coord: return true
		if coord + Vector2i(1, -1) == map_coord: return true
		if coord + Vector2i(-1, 1) == map_coord: return true

	return false
