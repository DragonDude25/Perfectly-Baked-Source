extends CharacterBody2D
@export var player: CharacterBody2D
var bopyspedy  = 0
var amplitytude = 0.45
var time = 0.0
var xscale = 0
var health = 2
@onready var explos = preload("res://explosion.tscn") 

func _ready():
	xscale = scale.x
	await get_tree().create_timer(2).timeout
	$Area2D/CollisionShape2D.disabled = false
func _process(delta):
	if player:
		if -(global_position.x - player.global_position.x) <= (-1):
			$Sprite2D.scale.x = -1
		
		else:
			$Sprite2D.scale.x = 1
		$Sprite2D.speed_scale = (abs(velocity.x) + abs(velocity.y)) * 0.0005

	
func _physics_process(delta):
	
	
	if Firelevel.fire >= 10:
		$Sprite2D.play("blue")
		$PointLight2D3.visible = false
		$PointLight2D4.visible = true
	
	if velocity != Vector2.ZERO:
		time += delta
		var SPINNY = sin(time * bopyspedy + abs (velocity.length()/5))
		$Sprite2D.scale.x = abs(velocity.x)/700 + xscale
		$Sprite2D.scale.y = xscale/scale.x 
	else:
		$Sprite2D.scale.x = move_toward($Sprite2D.scale.x, xscale, 0.1)
	var info = move_and_collide(velocity*delta)
	
	if info:
		velocity = velocity.bounce(info.get_normal())
		velocity *= 0.5
	velocity.x = move_toward(velocity.x, 0.0, .75)
	velocity.y = move_toward(velocity.y, 0.0, .75)
	if Firelevel.fire == 11:
		$Sprite2D.modulate.a -= 0.05
	if $Sprite2D.modulate.a <= 0:
		queue_free()
	if Firelevel.fire == 11:
		$PointLight2D4.modulate.a -= 0.05
func _on_timer_timeout():
	$Timer.wait_time = randf_range(5,6)
	$Timer.start()
	if player:
		velocity = (-(global_position - player.global_position).normalized())*600
	





func _on_area_2d_area_entered(area):
	if area.is_in_group("player"):
		area.burn()
		var fires = explos.instantiate()
		get_parent().add_child(fires)
		fires.global_position = global_position
