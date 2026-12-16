extends CharacterBody2D


var SPEED = 600.0
func get_dir():
	var direction = Input.get_axis("a", "d")
	velocity.x = direction * SPEED
	print(direction)
func _physics_process(delta: float) -> void:
	get_dir()

	move_and_slide()
