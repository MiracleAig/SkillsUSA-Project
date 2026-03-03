extends Node

@export var thorns_layer: TileMapLayer
@export var thorns_source_id: int = 0
@export var step_time: float = 0.10
@export var max_frame: int = 7 # desired growth steps (will clamp safely)

var thorn_cells: Array[Vector2i] = []
var base_rows: Dictionary = {}  # cell -> int
var alt_tiles: Dictionary = {}  # cell -> int

var grid_size := Vector2i(0, 0) # (columns, rows)

func _ready() -> void:
	_cache_atlas_grid_size()
	_cache_thorns()
	await _play_growth()

func _cache_atlas_grid_size() -> void:
	var ts := thorns_layer.tile_set
	var src := ts.get_source(thorns_source_id)
	if src is TileSetAtlasSource:
		grid_size = (src as TileSetAtlasSource).get_atlas_grid_size()
	else:
		push_error("Source %d is not a TileSetAtlasSource." % thorns_source_id)

func _cache_thorns() -> void:
	thorn_cells.clear()
	base_rows.clear()
	alt_tiles.clear()

	for cell in thorns_layer.get_used_cells():
		if thorns_layer.get_cell_source_id(cell) != thorns_source_id:
			continue
		thorn_cells.append(cell)
		base_rows[cell] = thorns_layer.get_cell_atlas_coords(cell).y
		alt_tiles[cell] = thorns_layer.get_cell_alternative_tile(cell)

func _apply_frame(frame: int) -> void:
	var max_x := grid_size.x - 1
	var max_y := grid_size.y - 1

	for cell in thorn_cells:
		var base_row: int = int(base_rows[cell])
		var alt: int = int(alt_tiles[cell])

		# itch rule: move right + down, but clamp so we never go out of bounds
		var f = min(frame, max_x, max_y - base_row)

		var atlas := Vector2i(f, base_row + f)
		thorns_layer.set_cell(cell, thorns_source_id, atlas, alt)

func _play_growth() -> void:
	for frame in range(0, max_frame + 1):
		_apply_frame(frame)
		if frame != max_frame:
			await get_tree().create_timer(step_time).timeout
