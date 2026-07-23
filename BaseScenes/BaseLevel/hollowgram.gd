extends TileMapLayer
class_name Hollowgram

const RED : Color = Color("b5374296")
const BLUE : Color = Color("3cffff96")



func preview(map_coord : Vector2i, tile_coord : Vector2i):
	clear()
	set_cell(map_coord, 1, tile_coord)

func set_color(color : Color):
	modulate = color
