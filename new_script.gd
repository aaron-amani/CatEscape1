
extends CharacterBody2D

@export var gravity: float = 1200.0
@export var jump_force: float = 450.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:

	# Gravité
	if not is_on_floor():
		velocity.y += gravity * delta

	# Saut
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -jump_force

	# Position horizontale fixe
	velocity.x = 0

	move_and_slide()

	# Animations
	if is_on_floor():
		sprite.play("run")
	else:
		if sprite.sprite_frames.has_animation("jump"):
			sprite.play("jump")
		else:
			sprite.pause()
