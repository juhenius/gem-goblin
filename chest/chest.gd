class_name Chest
extends Node2D

enum UpgradeType {
  AUTOGUN_DAMAGE,
  AUTOGUN_FIRE_DELAY,
  AUTOGUN_BURST,
}

@export var type: UpgradeType

func _on_area_2d_body_entered(body: Node2D) -> void:
  if body is not Player:
    return

  _apply_upgrade()
  queue_free()

func _apply_upgrade() -> void:
  if type == UpgradeType.AUTOGUN_DAMAGE:
    GameManager.autogun_damage += 1.0
  if type == UpgradeType.AUTOGUN_FIRE_DELAY:
    GameManager.autogun_fire_delay *= 0.75
  if type == UpgradeType.AUTOGUN_BURST:
    GameManager.autogun_burst += 1
