class_name Gem
extends Node2D

func _ready() -> void:
  GameManager.register_gem(self)

func _on_area_2d_body_entered(body: Node2D) -> void:
  if body is not Player:
    return

  GameManager.gem_collected(self)
  queue_free()
