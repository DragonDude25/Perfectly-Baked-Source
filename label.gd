extends Label


var run = false
func _ready():
	await get_tree().create_timer(3.256).timeout
	run = true



func _process(delta):
	if run == true:
		position.x = lerp(position.x, -5000.0, 0.01)
		await get_tree().create_timer(3.256).timeout
		queue_free()
