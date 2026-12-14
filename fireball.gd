extends Node2D
@onready var explos = preload("res://explosion.tscn") 
@export var vspd = 2.0
@export var hspd = 2.0
@export var vamp = 2.0
@export var hamp = 2.0
var time = 0
var pos = Vector2.ZERO


func _ready():
	await get_tree().create_timer(0.1).timeout
	pos = global_position
	await get_tree().create_timer(0.05).timeout
	$Sprite2D.visible = true
	$PointLight2D3.visible = true

	await get_tree().create_timer(2).timeout
	$Area2D/CollisionShape2D.disabled = false
	
	
func _process(delta):
	
	
	if Firelevel.fire >= 10:
		$Sprite2D.visible = false
		$Sprite2D2.visible = true
		$PointLight2D3.visible = false
		$PointLight2D4.visible = true
	
	
	
	await get_tree().create_timer(0.1).timeout
	time += delta
	global_position.x = sin(time * hspd) * hamp + pos.x
	global_position.y = cos(time * vspd) * vamp + pos.y
	$Sprite2D.rotation += 1
	if Firelevel.fire == 11:
		$PointLight2D4.modulate.a -= 0.05
	if Firelevel.fire == 11:
		$Sprite2D.modulate.a -= 0.05
	if $Sprite2D.modulate.a <= 0:
		queue_free()
func _on_area_2d_area_entered(area):
	if area.is_in_group("player"):
		area.burn()
		var fires = explos.instantiate()
		get_parent().add_child(fires)
		fires.global_position = global_position
