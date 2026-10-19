extends Area2D

@onready var timer = $Timer

var death: bool = 0

func _on_body_entered(body: Node2D) -> void:
	print("ay caramba")
	Engine.time_scale = 0.5
	body.get_node("CollisionShape2D").queue_free()
	death = 0

	
	timer.start()
	
	
func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0
	get_tree().reload_current_scene() # Replace with function body.
