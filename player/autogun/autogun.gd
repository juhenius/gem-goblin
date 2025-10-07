class_name Autogun
extends Node2D

const BULLET_SCENE := preload("res://player/autogun/autogun_bullet.tscn")
const BULLET_SPAWN_OFFSET := 10.0
const BURST_DURATION := 0.5

@onready var _target_tracker: Area2D = %TargetTracker
@onready var _range: CollisionShape2D = %Range

var seconds_until_next_fire := GameManager.autogun_fire_delay
var seconds_until_next_spawn := 0.0
var bullets_remaining_in_burst := 0
var burst_target: Vector2

var targeting_range: float:
  set(value):
    var circle: CircleShape2D = _range.shape
    circle.radius = value


func _ready() -> void:
  targeting_range = 256.0

func _physics_process(delta: float) -> void:
  if not GameManager.is_playing():
    return

  if bullets_remaining_in_burst > 0:
    seconds_until_next_spawn -= delta
    if seconds_until_next_spawn < 0.0:
      _spawn()
  else:
    seconds_until_next_fire -= delta
    if seconds_until_next_fire < 0.0:
      _fire()

func _fire() -> void:
  var target := _find_target()
  if target == null:
    return

  seconds_until_next_fire = GameManager.autogun_fire_delay
  bullets_remaining_in_burst = GameManager.autogun_burst
  seconds_until_next_spawn = 0.0
  burst_target = target.global_position

func _spawn() -> void:
  seconds_until_next_spawn = BURST_DURATION / GameManager.autogun_burst
  bullets_remaining_in_burst -= 1

  var bullet_number = GameManager.autogun_burst - bullets_remaining_in_burst
  var offset_multiplier = 0.05 * bullet_number
  var angle_offset = randf_range(-offset_multiplier, offset_multiplier)

  var bullet: AutogunBullet = BULLET_SCENE.instantiate()
  get_tree().root.add_child(bullet)
  var direction_to_target = global_position.direction_to(burst_target)
  var shoot_direction = direction_to_target.rotated(angle_offset)
  bullet.global_position = global_position + shoot_direction * BULLET_SPAWN_OFFSET
  bullet.look_at(bullet.global_position + shoot_direction)


func _find_target() -> Enemy:
  var enemies_in_range := _target_tracker.get_overlapping_bodies()
  var result: Enemy
  var distance_to_closest_enemy: float = INF

  for body in enemies_in_range:
    if body is not Enemy:
      continue

    var distance = global_position.distance_to(body.global_position)
    if distance < distance_to_closest_enemy:
      distance_to_closest_enemy = distance
      result = body

  return result
