extends CharacterBody2D

@onready var explos = preload("res://explosion.tscn") 
var SPEED = 300.0
var direction = 0
var directionVec = 0
var readyi = false

func _ready():
	await get_tree().create_timer(0.5).timeout
	readyi = true

func _physics_process(delta):
	
	
	
	
	if Firelevel.fire >= 10:
		$Sprite2D.visible = false
		$Sprite2D2.visible = true



	if Firelevel.fire == 11:
		$Sprite2D.modulate.a -= 0.05
	if $Sprite2D.modulate.a <= 0:
		queue_free()


	if direction != 0:
		velocity.x = direction * SPEED
	elif directionVec != Vector2.ZERO:
		velocity = directionVec * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
	move_and_slide()





func _on_area_2d_area_entered(area):
	if area.is_in_group("player"):
		area.burn()
		var fires = explos.instantiate()
		get_parent().add_child(fires)
		fires.global_position = global_position
		queue_free()
