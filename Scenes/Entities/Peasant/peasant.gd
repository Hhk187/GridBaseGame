extends Sprite2D



var tile_size_x := 32
var tile_size_y := 16
var tile_size := Vector2i(tile_size_x, tile_size_y)
var offset_pos := Vector2(16, 8)

@export var tile_map : TileMapLayer
@export var visual_line : Line2D


var pathfinding_grid: AStarGrid2D = AStarGrid2D.new()
var path_to_target: Array = []
@export var target_pos : Vector2


func _ready() -> void:
	pathfinding_grid.region = tile_map.get_used_rect()
	pathfinding_grid.cell_size = tile_size
	pathfinding_grid.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	pathfinding_grid.update()

func _path_update():
	path_to_target = pathfinding_grid.get_point_path(
		tile_map.local_to_map(global_position),
		target_pos
		)
	visual_line.points = path_to_target
	
	path_to_target.remove_at(0)
	if path_to_target.is_empty(): return
	global_position = path_to_target[0] + offset_pos



func _on_timer_timeout() -> void:
	_path_update()
