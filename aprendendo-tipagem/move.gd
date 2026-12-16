
extends CharacterBody2D
@onready var sprite = $sprite
var speed = 100.0
var gravity = 500.0
var jump_power = 150
func _physics_process(delta: float) -> void:
	if velocity.x <= 1:
		pass
	if Zrzrzr.health <= 0:
		print("player died")
		Zrzrzr.health = 150
	if not is_on_floor():
		velocity.y += gravity * delta
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y -= jump_power 
		pass
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed
	move_and_slide()
