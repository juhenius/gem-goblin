class_name HealthPickup
extends Node2D

@export var heal_amount: float = 100.0

func _on_area_2d_body_entered(body: Node2D) -> void:
  if body is not Player:
    return

  body.heal(heal_amount)
  queue_free()
