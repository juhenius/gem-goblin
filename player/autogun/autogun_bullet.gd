class_name AutogunBullet
extends Node2D

const SPEED := 300
const DIRECTION := Vector2.RIGHT

@onready var _hit_detector: ShapeCast2D = %HitDetector

func _ready() -> void:
  _hit_detector.max_results = 1

func _physics_process(delta: float) -> void:
  _hit_detector.target_position = DIRECTION * SPEED * delta
  _hit_detector.enabled = true
  _hit_detector.force_shapecast_update()

  if _hit_detector.is_colliding():
    queue_free()
    var collider := _hit_detector.get_collider(0)
    if collider is Enemy:
      collider.take_damage(GameManager.autogun_damage)
  else:
    var forward = DIRECTION.rotated(rotation)
    global_position += forward * SPEED * delta
