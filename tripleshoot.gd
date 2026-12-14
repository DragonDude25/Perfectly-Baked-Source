extends Node2D
var shoottime = randi_range(200,300)
var between
@export var player : CharacterBody2D
@onready var bullet = preload("res://fire.tscn")
@export var active = false
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	
	if Firelevel.fire >= 10:
		$Sprite2D.visible = false
		$Sprite2D2.visible = true
		$PointLight2D3.visible = false
		$PointLight2D4.visible = true
	
	
	
	if Firelevel.fire < 11:
		if active:
			if shoottime > 0:
				shoottime -= 1
			if shoottime <= 0:
				shoottime = randi_range(200,300)
				between = randf_range(.075, .25)
				shoot()
				$shhoot.play()
				await get_tree().create_timer(between).timeout
				between = randf_range(.075, .25)
				shoot()
				$shhoot.play()
				await get_tree().create_timer(between).timeout
				if Firelevel.fire >= 9:
					between = randf_range(.075, .25)
					shoot()
					$shhoot.play()

func shoot():
	var SHOOT = bullet.instantiate()
	get_parent().add_child(SHOOT)
	SHOOT.global_position = global_position
	SHOOT.directionVec = -(global_position - player.global_position ).normalized()
	SHOOT.SPEED = 350.1
