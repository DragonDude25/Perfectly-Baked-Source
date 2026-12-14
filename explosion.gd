extends CPUParticles2D
var waitup = .45

# Called when the node enters the scene tree for the first time.
func _ready():
	if Firelevel.fire >= 10:
		emitting = false
		$CPUParticles2D.emitting = true
		waitup = .6
	await get_tree().create_timer(waitup).timeout
	queue_free()
