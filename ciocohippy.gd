extends Area2D



func _ready():
	await get_tree().create_timer(10.7).timeout
	queue_free()


func _on_area_entered(area):
	if area.is_in_group("player"):
		area.get_parent().heal()
		queue_free()
