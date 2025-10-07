class_name Terrain
extends TileMapLayer

var cell_data: Dictionary[Vector2i, TileStatus] = {}

const GROUND_TILE_SOURCE_ID := 0
const ROCK_TILE_SOURCE_ID := 1
const RUBBLE_TILE := Vector2i(0, 0)
const TERRAIN_SIZE := 3000

var tile_resolver: TileResolver = TileResolver.new()

func _ready() -> void:
  _recalculate_tiles_in_area(Rect2(
    TERRAIN_SIZE * -0.5,
    TERRAIN_SIZE * -0.5,
    TERRAIN_SIZE,
    TERRAIN_SIZE))

func dig(world_position: Vector2, damage: float):
  var coords := _get_tile_coords_from_global(world_position)
  if not _is_rock_tile(coords):
    return

  var status := _get_tile_status(coords)

  status.durability -= damage
  if status.durability < 0.0:
    _break_tile(coords)

func _recalculate_tiles_in_area(area: Rect2) -> void:
  var min_coords = _get_tile_coords_from_global(area.position)
  var max_coords = _get_tile_coords_from_global(area.end)
  for y in range(min_coords.y, max_coords.y + 1):
    for x in range(min_coords.x, max_coords.x + 1):
      var coords := Vector2i(x, y)
      if _is_valid_tile(coords):
        _recalculate_tile(coords)

func _recalculate_around_tile(coords: Vector2i) -> void:
    for y in range(coords.y - 1, coords.y + 2):
        for x in range(coords.x - 1, coords.x + 2):
            _recalculate_tile(Vector2i(x, y))

func _break_tile(coords: Vector2i) -> void:
  _clear_tile_status(coords)
  set_cell(coords, GROUND_TILE_SOURCE_ID, RUBBLE_TILE)
  _recalculate_around_tile(coords)

func _get_tile_coords_from_global(pos: Vector2) -> Vector2i:
  return local_to_map(to_local(pos))

func _get_tile_status(coords: Vector2i) -> TileStatus:
  if not coords in cell_data:
    cell_data[coords] = TileStatus.new()
  return cell_data[coords]

func _clear_tile_status(coords: Vector2i) -> void:
  cell_data.erase(coords)

func _is_valid_tile(coords: Vector2i) -> bool:
  return get_cell_source_id(coords) != -1

func _is_ground_tile(coords: Vector2i) -> bool:
  return get_cell_source_id(coords) == GROUND_TILE_SOURCE_ID

func _is_rock_tile(coords: Vector2i) -> bool:
  return get_cell_source_id(coords) == ROCK_TILE_SOURCE_ID

func _recalculate_tile(coords: Vector2i) -> void:
  if not _is_rock_tile(coords):
    return

  var get_tile_type = func (c: Vector2i) -> String:
    if _is_rock_tile(c):
      return "#"
    if _is_ground_tile(c):
      return "."
    return "-"

  var tile := tile_resolver.resolve_tile(coords, get_tile_type)
  set_cell(coords, ROCK_TILE_SOURCE_ID, tile)

class TileStatus extends RefCounted:
  var durability: float = 1.0
