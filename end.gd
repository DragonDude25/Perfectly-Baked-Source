extends Node2D
var shakjeonce = false
var framse = 1 
var camzoom = 4
var shakes = false
var speedup = 0
var speedup2 = 0
func _ready():
	$Camera2D.zoom = Vector2(camzoom,camzoom)
	$Camera2D.global_position = $zoom.global_position

func _process(delta):
	$Camera2D.zoom = lerp($Camera2D.zoom, Vector2(camzoom,camzoom), 0.1)
	if Input.is_action_just_pressed("x"):
		framse += 1
	if framse == 1:
		camzoom = 1.75
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom.global_position, 0.05)
	if framse == 2:
		camzoom = 1.5
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom2.global_position, 0.05)
	if framse == 3:
		camzoom = 1.5
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom3.global_position, 0.05)
	if framse == 4:
		camzoom = lerp(camzoom, 1.5, 0.1)  
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom4.global_position, 0.00005 + speedup)
		speedup += 0.00005 + speedup2
		speedup2 += 0.000005
	if framse == 5:
		camzoom = 2.35
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom5.global_position, 0.05)
	if framse == 6:
		get_tree().quit()
