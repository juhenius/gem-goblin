extends Path2D

@onready var _sampler: PathFollow2D = %Sampler

func spawn(enemy_type: Enemy.EnemyType) -> Enemy:
  var enemy_instance: Enemy = GameManager.enemy_scene.instantiate()
  enemy_instance.global_position = get_spawn_point()
  enemy_instance.type = enemy_type
  return enemy_instance

func get_spawn_point() -> Vector2:
  const max_attempts = 5
  var best_point: Vector2
  var best_distance: float = INF

  for i in range(max_attempts):
    _sampler.progress_ratio = randf()
    var point = _sampler.global_position
    var map := get_world_2d().navigation_map
    var closest_point := NavigationServer2D.map_get_closest_point(map, point)
    var distance = point.distance_to(closest_point)

    if distance < 25.0:
      return closest_point

    if distance < best_distance:
      best_distance = distance
      best_point = closest_point

  return best_point
