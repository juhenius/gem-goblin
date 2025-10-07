extends Node

enum GameState { LOADING, STARTED, RUNNING, ENDED }

signal run_started
signal player_died
signal player_wins
signal gems_updated

var enemy_scene := preload("res://enemy/enemy.tscn")
var state: GameState = GameState.LOADING
var player: Player
var gem_count: int = 0
var gems_collected: int = 0

# upgrades
var autogun_damage: float = 1.0
var autogun_fire_delay: float = 2.0
var autogun_burst: int = 1

func start_run():
  if state != GameState.STARTED:
    push_error("started run in invalid state")

  state = GameState.RUNNING
  run_started.emit()

func is_playing() -> bool:
  if state != GameState.RUNNING:
    return false

  if not player.is_alive():
    return false

  return true

func register_gem(_gem: Gem) -> void:
  gem_count += 1
  gems_updated.emit()

func gem_collected(_gem: Gem) -> void:
  gems_collected += 1
  gems_updated.emit()

  if gems_collected == gem_count:
    state = GameState.ENDED
    Engine.time_scale = 0.0
    player_wins.emit()
