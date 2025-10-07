class_name Game
extends Node2D

var spawn_delay := 0.5
var seconds_until_next_spawn := 0.0

@onready var _game_over_screen := %GameOverScreen
@onready var _game_screen := %GameScreen
@onready var _start_screen := %StartScreen
@onready var _victory_screen := %VictoryScreen

func _ready() -> void:
  GameManager.state = GameManager.GameState.STARTED
  _game_screen.visible = false
  _game_over_screen.visible = false
  _start_screen.visible = true
  _victory_screen.visible = false
  GameManager.run_started.connect(_handle_run_started)
  GameManager.player_wins.connect(_handle_player_win)
  GameManager.player_died.connect(_handle_player_death)

func _input(event: InputEvent) -> void:
  if GameManager.state != GameManager.GameState.STARTED:
    return

  if event is InputEventKey and event.pressed and not event.echo:
    GameManager.start_run()

func _process(delta: float) -> void:
  if GameManager.is_playing():
    seconds_until_next_spawn -= delta
    if seconds_until_next_spawn <= 0.0:
      seconds_until_next_spawn = spawn_delay
      _spawn()

func _spawn() -> void:
  var enemy: Enemy = %Spawner.spawn(_resolve_enemy_type())
  add_child(enemy)

func _resolve_enemy_type() -> Enemy.EnemyType:
  var gems := GameManager.gems_collected
  if gems < 15:
    return Enemy.EnemyType.BAT
  if gems < 30:
    return Enemy.EnemyType.BAT if randf() < 0.5 else Enemy.EnemyType.SLIME
  if gems < 45:
    return Enemy.EnemyType.SLIME
  if gems < 60:
    return Enemy.EnemyType.SLIME if randf() < 0.5 else Enemy.EnemyType.MAGE
  if gems < 75:
    return Enemy.EnemyType.MAGE
  if gems < 90:
    return Enemy.EnemyType.MAGE if randf() < 0.5 else Enemy.EnemyType.DEMON

  return Enemy.EnemyType.DEMON

func _handle_run_started() -> void:
  _game_screen.visible = true
  _game_over_screen.visible = false
  _start_screen.visible = false
  _victory_screen.visible = false

func _handle_player_death() -> void:
  _game_screen.visible = true
  _game_over_screen.visible = true
  _start_screen.visible = false
  _victory_screen.visible = false

func _handle_player_win() -> void:
  _game_screen.visible = true
  _game_over_screen.visible = false
  _start_screen.visible = false
  _victory_screen.visible = true
