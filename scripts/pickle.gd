extends Node2D

const SPEED = 100

var direction = 1
@onready var raycastleft: RayCast2D = $raycastleft
@onready var raycastright: RayCast2D = $raycastright
@onready var sprite_2d: Sprite2D = $Sprite2D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if raycastright.is_colliding():
		direction = -1
		sprite_2d.flip_h = true
	if raycastleft.is_colliding():
		direction = 1
		sprite_2d.flip_h = false
	
	position.x += direction * SPEED * delta
