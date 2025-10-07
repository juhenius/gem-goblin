class_name Player
extends CharacterBody2D

const SPEED := 200.0
const DECELERATION := 1800.0
const DIG_DAMAGE_PER_SECOND := 5.0
const ENEMY_DAMAGE_PER_SECOND := 25.0

var maximum_health: float = 100.0
var current_health: float = maximum_health

@onready var _damage_area: Area2D = %DamageArea
@onready var _health_bar: ProgressBar = %HealthBar

func _ready() -> void:
  GameManager.player = self
  _set_health(maximum_health)

func _physics_process(delta: float) -> void:
  if not GameManager.is_playing():
    return

  var input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
  _move(input, delta)
  _dig(input, delta)
  _take_damage_from_enemies(delta)

func _move(input: Vector2, delta: float):
  if input.length() > 0.0:
    velocity = SPEED * input
  else:
    velocity = velocity.move_toward(Vector2.ZERO, delta * DECELERATION)
  move_and_slide()

func _dig(input: Vector2, delta: float):
  var ray: RayCast2D = _resolve_ray_from_input(input)
  if ray == null:
    return

  if not ray.is_colliding():
    return

  var target = ray.get_collider()
  if target is not Terrain:
    return

  #target.dig(ray.get_collision_point(), 1 * delta)
  target.dig(global_position + ray.target_position, DIG_DAMAGE_PER_SECOND * delta)

func _resolve_ray_from_input(input: Vector2) -> RayCast2D:
  if input.x < 0:
    return %DigLeft
  if input.x > 0:
    return %DigRight
  if input.y < 0:
    return %DigUp
  if input.y > 0:
    return %DigDown
  return null

func _take_damage_from_enemies(delta: float) -> void:
  var bodies := _damage_area.get_overlapping_bodies()
  if bodies.size() > 0:
    var damage = bodies.size() * ENEMY_DAMAGE_PER_SECOND * delta
    _set_health(current_health - damage)

func heal(heal_amount: float) -> void:
  _set_health(current_health + heal_amount)

func _set_health(value: float) -> void:
  if value > maximum_health:
    value = maximum_health

  current_health = value
  _health_bar.value = ceili(current_health / maximum_health * 100)

  if current_health < 0.0:
    GameManager.player_died.emit()

func is_alive() -> bool:
  return current_health > 0.0
