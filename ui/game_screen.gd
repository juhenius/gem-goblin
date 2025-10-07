extends CanvasLayer

@onready var _gem_count: Label = %GemCount

func _ready() -> void:
  GameManager.gems_updated.connect(_handle_gems_updated)
  _handle_gems_updated()

func _handle_gems_updated() -> void:
  _gem_count.text = "%d / %d" % [GameManager.gems_collected, GameManager.gem_count]
