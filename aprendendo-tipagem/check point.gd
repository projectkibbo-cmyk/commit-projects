extends Area2D

var spawn_location = Vector2(-314.0, -281.0)

func _on_body_entered(body: Node2D) -> void:
	Zrzrzr.health -= 50
	if body.name == "PLAYER":
		body.global_position = spawn_location
