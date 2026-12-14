extends Node2D
var fireguydeployed1 = false
var fireguydeployed2 = false
var fireguydeployed3 = false
var balldeployed1 = false
var ballydeployed2 = false
var balldeployed3 = false


@onready var choco = preload("res://ciocohippy.tscn")
@onready var guy = preload("res://fire_guy.tscn")
@onready var ball = preload("res://fire_ball.tscn")

@onready var player = $Cookie

func _process(delta):
	
	if Firelevel.fire >= 10:
		$Hotrod.visible = false
		$Hotrod2.visible = false
		$Hotrod4.visible = false
		$Hotrod11.visible = false
		$Hotrod5.visible = true
		$Hotrod6.visible = true
		$Hotrod7.visible = true
		$Hotrod8.visible = true
		$Cover.modulate.r = 0.15
	
	if Firelevel.fire == 1 and balldeployed1 == false:
		var proj = ball.instantiate()
		add_child(proj)
		proj.global_position = $ball_node3.global_position
		balldeployed1 = true
		proj.vspd = 1.5
		proj.vamp = 600
	if Firelevel.fire == 7:
		$tripleshoot3.active = true
		$tripleshoot4.active = true
	if Firelevel.fire == 3 and ballydeployed2 == false:
		var proj = ball.instantiate()
		add_child(proj)
		proj.global_position = $ball_node4.global_position
		ballydeployed2 = true
		proj.vspd = 2.5
		proj.vamp = 600
		
	if Firelevel.fire == 6 and balldeployed3 == false:
		var proj = ball.instantiate()
		add_child(proj)
		proj.global_position = $ball_node5.global_position
		balldeployed3 = true
		proj.hspd = 2
		proj.hamp = 750
		
	if Firelevel.fire == 11:
		await get_tree().create_timer(5).timeout
		get_tree().change_scene_to_file("res://end.tscn")
	if Firelevel.fire == 4:
		$tripleshoot.active = true
		$tripleshoot2.active = true
	if Firelevel.fire == 2 and fireguydeployed1 == false:
		var proj = guy.instantiate()
		add_child(proj)
		proj.global_position = $guy_node.global_position
		proj.player = player
		fireguydeployed1 = true
	if Firelevel.fire == 5 and fireguydeployed2 == false:
		var proj = guy.instantiate()
		add_child(proj)
		proj.global_position = $guy_node2.global_position
		proj.player = player
		fireguydeployed2 = true
	if Firelevel.fire == 8 and fireguydeployed3 == false:
		var proj = guy.instantiate()
		add_child(proj)
		proj.global_position = $guy_node.global_position
		proj.player = player
		fireguydeployed3 = true


func _on_timer_timeout():
	Firelevel.fire += 1
	$Timer.start()


func _on_chocochippyspawn_timeout():
	var heal = choco.instantiate()
	add_child(heal)
	heal.global_position.x = randf_range(600, 1900)
	heal.global_position.y = randf_range(225, 1250)
	$chocochippyspawn.wait_time = randi_range(20, 30)
	$chocochippyspawn.start()
