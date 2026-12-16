extends CharacterBody2D


var speed = 500
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y =-750
	var dir = Input.get_axis("a", "d")
	velocity.x = dir *speed
	move_and_slide()
