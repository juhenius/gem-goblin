class_name TileResolver
extends RefCounted

const FALLBACK_TILE := Vector2i(7, 5)
const TILES: Dictionary[Vector2i, Array] = {
    Vector2i(0, 0): [
      "?.?",
      ".x#",
      "?##",
    ],
    Vector2i(2, 0): [
      "?.?",
      "#x.",
      "##?",
    ],
    Vector2i(2, 2): [
      "##?",
      "#x.",
      "?.?",
    ],
    Vector2i(0, 2): [
      "?##",
      ".x#",
      "?.?",
    ],
    Vector2i(1, 0): [
      "?.?",
      "#x#",
      "###",
    ],
    Vector2i(0, 1): [
      "?##",
      ".x#",
      "?##",
    ],
    Vector2i(1, 2): [
      "###",
      "#x#",
      "?.?",
    ],
    Vector2i(2, 1): [
      "##?",
      "#x.",
      "##?",
    ],
    Vector2i(1, 1): [
      "###",
      "#x#",
      "###",
    ],

    Vector2i(3, 0): [
      "?.?",
      ".x.",
      "?#?",
    ],
    Vector2i(3, 1): [
      "?#?",
      ".x.",
      "?#?",
    ],
    Vector2i(3, 2): [
      "?#?",
      ".x.",
      "?.?",
    ],
    Vector2i(0, 3): [
      "?.?",
      ".x#",
      "?.?",
    ],
    Vector2i(1, 3): [
      "?.?",
      "#x#",
      "?.?",
    ],
    Vector2i(2, 3): [
      "?.?",
      "#x?",
      "?.?",
    ],
    Vector2i(3, 3): [
      "?.?",
      ".x.",
      "?.?",
    ],

    Vector2i(4, 0): [
      "?.?",
      ".x#",
      "?#.",
    ],
    Vector2i(5, 0): [
      "?.?",
      "#x.",
      ".#?",
    ],
    Vector2i(4, 1): [
      "?#.",
      ".x#",
      "?.?",
    ],
    Vector2i(5, 1): [
      ".#?",
      "#x.",
      "?.?",
    ],

    Vector2i(6, 0): [
      "?.?",
      "#x#",
      ".#.",
    ],
    Vector2i(7, 0): [
      ".#.",
      "#x#",
      "?.?",
    ],
    Vector2i(6, 1): [
      "?#.",
      ".x#",
      "?#.",
    ],
    Vector2i(7, 1): [
      ".#?",
      "#x.",
      ".#?",
    ],

    Vector2i(4, 2): [
      "###",
      "#x#",
      "##.",
    ],
    Vector2i(5, 2): [
      "###",
      "#x#",
      ".##",
    ],
    Vector2i(4, 3): [
      "##.",
      "#x#",
      "###",
    ],
    Vector2i(5, 3): [
      ".##",
      "#x#",
      "###",
    ],

    Vector2i(6, 2): [
      "###",
      "#x#",
      ".#.",
    ],
    Vector2i(7, 2): [
      ".#.",
      "#x#",
      "###",
    ],
    Vector2i(6, 3): [
      "##.",
      "#x#",
      "##.",
    ],
    Vector2i(7, 3): [
      ".##",
      "#x#",
      ".##",
    ],

    Vector2i(0, 4): [
      "?#.",
      ".x#",
      "?##",
    ],
    Vector2i(1, 4): [
      ".#?",
      "#x.",
      "##?",
    ],
    Vector2i(0, 5): [
      "?##",
      ".x#",
      "?#.",
    ],
    Vector2i(1, 5): [
      "##?",
      "#x.",
      ".#?",
    ],

    Vector2i(2, 4): [
      "?.?",
      "#x#",
      ".##",
    ],
    Vector2i(3, 4): [
      "?.?",
      "#x#",
      "##.",
    ],
    Vector2i(2, 5): [
      ".##",
      "#x#",
      "?.?",
    ],
    Vector2i(3, 5): [
      "##.",
      "#x#",
      "?.?",
    ],

    Vector2i(4, 4): [
      ".#.",
      "#x#",
      ".##",
    ],
    Vector2i(5, 4): [
      ".#.",
      "#x#",
      "##.",
    ],
    Vector2i(4, 5): [
      ".##",
      "#x#",
      ".#.",
    ],
    Vector2i(5, 5): [
      "##.",
      "#x#",
      ".#.",
    ],

    Vector2i(6, 4): [
      "##.",
      "#x#",
      ".##",
    ],
    Vector2i(6, 5): [
      ".##",
      "#x#",
      "##.",
    ],
    Vector2i(7, 4): [
      ".#.",
      "#x#",
      ".#.",
    ],
}

func resolve_tile(coords: Vector2i, get_tile_type: Callable) -> Vector2i:
  for tile in TILES.keys():
    var rule = TILES.get(tile)
    if _matches_rule(rule, coords, get_tile_type):
      return tile
  return FALLBACK_TILE

func _matches_rule(rule: Array, coords: Vector2i, get_tile_type: Callable) -> bool:
  for y in range(-1, 2):
    for x in range(-1, 2):
      var target = rule[y+1][x+1]
      if target == "?" or target == "x":
        continue
      if get_tile_type.call(coords + Vector2i(x, y)) != target:
        return false

  return true
