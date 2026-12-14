extends AnimatedSprite2D

@export var time_real = 30
var shake_time = 0
@export var intensity = 1

func _process(delta):
	shake_time -= 1
	if shake_time >= 1:
		position.y = randf_range(-shake_time/intensity, shake_time/intensity) 
		position.x = randf_range(-shake_time/intensity, shake_time/intensity) 
func shake():
	shake_time = time_real
