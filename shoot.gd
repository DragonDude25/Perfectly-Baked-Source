extends Node2D
@export var on = false
@export var left = true
@onready var proj = preload("res://fire.tscn")
@export var ratemin = 11
@export var ratemax = 16
@export var speedmin = 75
@export var speedmax = 250



var dir = 0
func _ready():
	if left:
		dir = -1
	else:
		dir = 1
	$Timer.wait_time = randf_range(0,ratemax- ((Firelevel.fire-1)*.5))
	$Timer.start()

func _on_timer_timeout():
	if on:
		if Firelevel.fire < 11:
			$shhoot.play()
			$Timer.wait_time = randf_range(ratemin,ratemax- ((Firelevel.fire-1)*.5))
			$Timer.start()
			var fire = proj.instantiate()
			get_parent().add_child(fire)
			fire.global_position = global_position
			fire.direction = dir
			fire.SPEED = randf_range(speedmin ,speedmax + ((Firelevel.fire-1)* 50))
