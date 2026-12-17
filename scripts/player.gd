
extends CharacterBody2D
class_name RunnerPlayer

@export var gravity: float = 1200.0
@export var jump_force: float = 450.0
@export var max_fall_speed: float = 800.0
@export var hurt_duration: float = 0.35

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound = get_node_or_null("JumpSound")
@onready var hit_sound = get_node_or_null("HitSound")

var is_hurt: bool = false
var is_dead: bool = false
var hurt_timer: float = 0.0
var jump_requested: bool = false


func _ready() -> void:
	add_to_group("player")
	play_animation("idle")


func _physics_process(delta: float) -> void:
	if is_dead:
		return

	if is_hurt:
		hurt_timer -= delta

		if hurt_timer <= 0.0:
			is_hurt = false
			sprite.modulate = Color.WHITE

	if not is_on_floor():
		velocity.y = minf(
			velocity.y + gravity * delta,
			max_fall_speed
		)

	if Input.is_action_just_pressed("jump") or jump_requested:
		jump()

	jump_requested = false
	velocity.x = 0.0

	move_and_slide()
	update_animation()


func request_jump() -> void:
	jump_requested = true


func jump() -> void:
	if not is_on_floor() or is_dead:
		return

	velocity.y = -jump_force

	if jump_sound != null:
		jump_sound.play()


func update_animation() -> void:
	if is_dead or is_hurt:
		return

	if not is_on_floor():
		if sprite.sprite_frames.has_animation("jump"):
			play_animation("jump")
		else:
			sprite.pause()
	else:
		play_animation("run")


func take_hit() -> void:
	if is_dead or is_hurt:
		return

	is_hurt = true
	hurt_timer = hurt_duration

	sprite.modulate = Color.RED

	if hit_sound != null:
		hit_sound.play()

	play_animation("hurt")


func die() -> void:
	is_dead = true
	velocity = Vector2.ZERO

	sprite.modulate = Color.WHITE

	play_animation("hurt")
	sprite.pause()

	set_physics_process(false)


func play_animation(animation_name: String) -> void:
	if sprite.sprite_frames == null:
		return

	if sprite.sprite_frames.has_animation(animation_name):
		sprite.play(animation_name)


func apply_gravity(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
		velocity.y = minf(velocity.y, max_fall_speed)


func handle_jump() -> void:
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_force
		jump_sound.play()
