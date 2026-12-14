extends Node2D
var shakjeonce = false
var framse = 1 
var camzoom = 4
var shakes = false
var zoomout = 2
func _ready():
	$Camera2D.zoom = Vector2(camzoom,camzoom)
	$Camera2D.global_position = $zoom.global_position

func _process(delta):
	$Camera2D.zoom = lerp($Camera2D.zoom, Vector2(camzoom,camzoom), 0.1)
	if Input.is_action_just_pressed("x"):
		framse += 1
	if framse == 1:
		camzoom = 2 
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom.global_position, 0.05)
	if framse == 2:
		camzoom = 1.5
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom2.global_position, 0.05)
	if framse == 3:
		camzoom = 1.25
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom3.global_position, 0.05)
	if framse == 4:
		camzoom = 2.1
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom4.global_position, 0.05)
	if framse == 5:
		camzoom = 1.25
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom5.global_position, 0.1)
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom5.global_position, 0.05)
		if !shakjeonce:
			await  get_tree().create_timer(0.1).timeout
			$Camera2D.shake()
			shakjeonce = true
	if framse == 6:
		camzoom = 3
		$Camera2D.global_position = lerp($Camera2D.global_position, $zoom6.global_position, 0.05)
	if framse == 7:
		get_tree().change_scene_to_file("res://tstscn.tscn")
