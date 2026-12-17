
extends Node2D

enum GameState {
	MENU,
	PLAYING,
	PAUSED,
	GAME_OVER
}

static var auto_start: bool = false
const SAVE_PATH = "user://cat_escape.save"

const OBSTACLE_SCENE = preload(
	"res://scenes/obstacle.tscn"
)

const HUD_SCRIPT = preload(
	"res://scripts/hud.gd"
)

const OBSTACLE_TEXTURES = [
	preload("res://assets/obstacles/crate.png"),
	preload("res://assets/obstacles/cone.png"),
	preload("res://assets/obstacles/trash_bin.png")
]

const OBSTACLE_HEIGHTS = [
	32.0,
	24.0,
	40.0
]

@export_group("Difficulty")
@export var initial_speed: float = 180.0
@export var max_speed: float = 450.0
@export var acceleration: float = 2.0

@export_group("World")
@export var ground_y: float = 280.0
@export var min_obstacle_gap: float = 320.0
@export var max_obstacle_gap: float = 520.0

@onready var player: RunnerPlayer = $Player
@onready var chaser: Chaser = $Chaser

@onready var obstacles: Node2D = $Obstacles
@onready var spawner: Timer = $ObstacleSpawner

@onready var sky: Parallax2D = $Sky
@onready var far_city: Parallax2D = $FarCity
@onready var near_city: Parallax2D = $NearCity
@onready var ground_visual: Parallax2D = $GroundVisual

@onready var music = get_node_or_null("Music")

var state: GameState = GameState.MENU

var world_speed: float = 0.0
var distance: float = 0.0

var score: int = 0
var best_score: int = 0
var collisions: int = 0

var hud: RunnerHUD


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_PAUSABLE

	load_record()

	chaser.player_caught.connect(
		_on_player_caught
	)

	chaser.set_player(player)

	spawner.one_shot = true
	spawner.stop()

	spawner.timeout.connect(
		spawn_obstacle
	)

	create_hud()
	prepare_menu()
	
	if auto_start:
		auto_start = false
		start_game()


func create_hud() -> void:
	hud = HUD_SCRIPT.new()
	hud.name = "HUD"

	add_child(hud)

	hud.start_requested.connect(start_game)
	hud.restart_requested.connect(restart_game)
	hud.menu_requested.connect(return_to_menu)
	hud.pause_requested.connect(toggle_pause)
	hud.jump_requested.connect(_on_jump_requested)


func prepare_menu() -> void:
	state = GameState.MENU

	stop_world()

	if music != null:
		music.stop()

	player.play_animation("idle")

	chaser.play_animation("idle")

	hud.update_stats(0, best_score, 0.0)
	hud.show_menu(best_score)


func start_game() -> void:
	state = GameState.PLAYING

	score = 0
	distance = 0.0
	collisions = 0

	world_speed = initial_speed

	player.set_physics_process(true)
	chaser.set_physics_process(true)

	player.play_animation("run")
	chaser.play_animation("run")

	spawner.start(2.0)

	update_parallax()

	if music != null:
		music.play()

	hud.show_game()


func _physics_process(delta: float) -> void:
	if state != GameState.PLAYING:
		return

	update_difficulty(delta)
	update_score(delta)
	update_parallax()
	update_obstacles()

	hud.update_stats(
		score,
		maxi(score, best_score),
		chaser.get_danger()
	)


func update_difficulty(delta: float) -> void:
	world_speed = minf(
		world_speed + acceleration * delta,
		max_speed
	)


func update_score(delta: float) -> void:
	distance += world_speed * delta
	score = int(distance / 10.0)


func update_parallax() -> void:
	sky.autoscroll.x = -world_speed * 0.05

	far_city.autoscroll.x = -world_speed * 0.20

	near_city.autoscroll.x = -world_speed * 0.50

	ground_visual.autoscroll.x = -world_speed


func spawn_obstacle() -> void:
	if state != GameState.PLAYING:
		return

	var index: int = randi_range(
		0,
		OBSTACLE_TEXTURES.size() - 1
	)

	var obstacle := (
		OBSTACLE_SCENE.instantiate() as RunnerObstacle
	)

	obstacle.position = Vector2(
		get_viewport_rect().size.x + 80.0,
		ground_y
	)

	obstacle.speed = world_speed

	obstacle.hit_player.connect(
		_on_player_hit
	)

	obstacles.add_child(obstacle)

	obstacle.setup(
		OBSTACLE_TEXTURES[index],
		OBSTACLE_HEIGHTS[index]
	)

	var gap: float = randf_range(
		min_obstacle_gap,
		max_obstacle_gap
	)

	var interval: float = maxf(
		gap / world_speed,
		0.9
	)

	spawner.start(interval)


func update_obstacles() -> void:
	for obstacle in obstacles.get_children():
		if obstacle is RunnerObstacle:
			obstacle.speed = world_speed


func _on_player_hit() -> void:
	if state != GameState.PLAYING:
		return

	collisions += 1

	player.take_hit()
	chaser.approach_player()


func _on_player_caught() -> void:
	if state != GameState.PLAYING:
		return

	state = GameState.GAME_OVER

	stop_world()

	player.die()

	if music != null:
		music.stop()

	var new_record: bool = score > best_score

	if new_record:
		best_score = score
		save_record()

	hud.update_stats(score, best_score, 1.0)

	hud.show_game_over(
		score,
		best_score,
		new_record
	)


func stop_world() -> void:
	spawner.stop()

	sky.autoscroll = Vector2.ZERO
	far_city.autoscroll = Vector2.ZERO
	near_city.autoscroll = Vector2.ZERO
	ground_visual.autoscroll = Vector2.ZERO

	player.set_physics_process(false)
	chaser.set_physics_process(false)

	for obstacle in obstacles.get_children():
		obstacle.set_physics_process(false)


func toggle_pause() -> void:
	match state:
		GameState.PLAYING:
			state = GameState.PAUSED

			hud.show_pause()

			get_tree().paused = true

		GameState.PAUSED:
			get_tree().paused = false

			state = GameState.PLAYING

			hud.show_game()


func _on_jump_requested() -> void:
	if state == GameState.PLAYING:
		player.request_jump()


func restart_game() -> void:
	auto_start = true

	get_tree().paused = false
	get_tree().reload_current_scene()


func return_to_menu() -> void:
	auto_start = false
	get_tree().paused = false
	get_tree().reload_current_scene()


func save_record() -> void:
	var file := FileAccess.open(
		SAVE_PATH,
		FileAccess.WRITE
	)

	if file != null:
		file.store_32(best_score)


func load_record() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return

	var file := FileAccess.open(
		SAVE_PATH,
		FileAccess.READ
	)

	if file != null and file.get_length() >= 4:
		best_score = file.get_32()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if state == GameState.PLAYING:
			get_viewport().set_input_as_handled()
			toggle_pause()

	elif event.is_action_pressed("restart"):
		match state:
			GameState.MENU:
				start_game()

			GameState.GAME_OVER:
				restart_game()

	elif event.is_action_pressed("restart"):
		match state:
			GameState.MENU:
				start_game()

			GameState.GAME_OVER:
				restart_game()
