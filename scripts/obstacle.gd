
extends Area2D
class_name RunnerObstacle

signal hit_player

var speed: float = 180.0
var has_hit: bool = false

@onready var sprite: Sprite2D = $Sprite2D
@onready var collision: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	collision_layer = 0
	collision_mask = 1

	monitoring = true

	body_entered.connect(_on_body_entered)


func setup(
	texture: Texture2D,
	target_height: float
) -> void:

	sprite.texture = texture
	sprite.centered = true

	var original_size: Vector2 = texture.get_size()

	var ratio: float = (
		target_height / original_size.y
	)

	sprite.scale = Vector2.ONE * ratio

	var display_size: Vector2 = original_size * ratio

	sprite.position.y = -display_size.y / 2.0

	var shape := RectangleShape2D.new()

	shape.size = display_size * Vector2(0.8, 0.9)

	collision.shape = shape

	collision.position.y = -shape.size.y / 2.0


func _physics_process(delta: float) -> void:
	position.x -= speed * delta

	if position.x < -150.0:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if has_hit:
		return

	if body.is_in_group("player"):
		has_hit = true

		hit_player.emit()

		# L'obstacle devient légèrement transparent
		# après avoir été touché.
		sprite.modulate.a = 0.5
