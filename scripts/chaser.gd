
extends Node2D
class_name Chaser

signal player_caught

@export var initial_distance: float = 110.0
@export var hit_penalty: float = 35.0
@export var catch_distance: float = 5.0
@export var follow_speed: float = 160.0

@export_group("Recovery")
@export var recovery_delay: float = 10.0
@export var recovery_speed: float = 3.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var current_distance: float
var player: Node2D
var has_caught: bool = false
var time_without_hit: float = 0.0


func _ready() -> void:
	current_distance = initial_distance

	sprite.speed_scale = 1.0

	play_animation("run")


func _physics_process(delta: float) -> void:
	if not is_instance_valid(player) or has_caught:
		return

	time_without_hit += delta

	# Récupération après une longue période sans erreur
	if time_without_hit >= recovery_delay:
		current_distance = minf(
			initial_distance,
			current_distance + recovery_speed * delta
		)

	var target_x: float = (
		player.global_position.x - current_distance
	)

	global_position.x = move_toward(
		global_position.x,
		target_x,
		follow_speed * delta
	)

	var actual_distance: float = (
		player.global_position.x - global_position.x
	)

	if actual_distance <= catch_distance:
		catch_player()


func set_player(target: Node2D) -> void:
	player = target

	global_position.x = (
		player.global_position.x - initial_distance
	)


func approach_player() -> void:
	if has_caught:
		return

	time_without_hit = 0.0

	current_distance = maxf(
		catch_distance,
		current_distance - hit_penalty
	)


func get_danger() -> float:
	var distance_range: float = maxf(
		initial_distance - catch_distance,
		1.0
	)

	return clampf(
		1.0 - (
			(current_distance - catch_distance)
			/ distance_range
		),
		0.0,
		1.0
	)


func catch_player() -> void:
	if has_caught:
		return

	has_caught = true

	play_animation("catch")

	player_caught.emit()


func play_animation(animation_name: String) -> void:
	if sprite.sprite_frames == null:
		return

	if sprite.sprite_frames.has_animation(animation_name):
		sprite.play(animation_name)
