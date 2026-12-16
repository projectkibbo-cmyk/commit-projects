extends Camera2D

var speed = 500

# Called every frame. 'delta' is the elapsed tim
func _physics_process(delta: float) -> void:
	velocity.x = 300
