class_name Enemy
extends CharacterBody2D

enum EnemyType { SLIME, BAT, MAGE, DEMON }

@onready var _agent: NavigationAgent2D = %NavigationAgent2D
@onready var _visuals: AnimatedSprite2D = %Visuals

var type: EnemyType = EnemyType.BAT
var maximum_health := 1.0
var current_health := maximum_health
var speed := 100.0

func _ready() -> void:
  _apply_preset(type)
  _recalculate_path()

func _physics_process(_delta: float) -> void:
  if _agent.is_navigation_finished():
    return

  var next_point = _agent.get_next_path_position()
  var direction = (next_point - global_position).normalized()
  velocity = direction * speed
  move_and_slide()

func _recalculate_path() -> void:
  if GameManager.player:
    _agent.target_position = GameManager.player.global_position
  else:
    _agent.target_position = global_position

func take_damage(amount: float) -> void:
  current_health -= amount
  if current_health <= 0.0:
    queue_free()

func _apply_preset(type: EnemyType) -> void:
  if type == EnemyType.BAT:
    _visuals.play("bat")
    maximum_health = 1
    current_health = 1
    speed = 100
  if type == EnemyType.SLIME:
    _visuals.play("slime")
    maximum_health = 4
    current_health = 4
    speed = 50
  if type == EnemyType.MAGE:
    _visuals.play("mage")
    maximum_health = 10
    current_health = 10
    speed = 75
  if type == EnemyType.DEMON:
    _visuals.play("demon")
    maximum_health = 20
    current_health = 20
    speed = 125
