extends Control
var turnspd = 0.05
var diaslsahekd = false
var speedup = 0
func _ready():
	$dial.play("default")

func _process(delta):
	if Input.is_action_just_pressed("test rotate"):
		Firelevel.fire += 1
	if Firelevel.fire == 0:
		$"dial/1r".visible = true
		pass
	elif Firelevel.fire == 1:
		rotation = lerp_angle(rotation, deg_to_rad(-30), turnspd)
		if rotation >= deg_to_rad(Firelevel.fire * -29.8):
			$"dial/2r".visible = true
		$"dial/1r".visible = false
	elif Firelevel.fire == 2:
		rotation = lerp_angle(rotation, deg_to_rad(-60), turnspd)
		if rotation >= deg_to_rad(Firelevel.fire * -29.8):
			$"dial/3r".visible = true
		$"dial/2r".visible = false
	elif Firelevel.fire == 3:
		rotation = lerp_angle(rotation, deg_to_rad(-90), turnspd)
		if rotation >= deg_to_rad(Firelevel.fire * -29.8):
			$"dial/4r".visible = true
		$"dial/3r".visible = false
	elif Firelevel.fire == 4:
		rotation = lerp_angle(rotation, deg_to_rad(-120), turnspd)
		if rotation >= deg_to_rad(Firelevel.fire * -29.8):
			$"dial/5r".visible = true
		$"dial/4r".visible = false
	elif Firelevel.fire == 5:
		rotation = lerp_angle(rotation, deg_to_rad(-150), turnspd)
		if rotation >= deg_to_rad(Firelevel.fire * -29.8):
			$"dial/6r".visible = true
		$"dial/5r".visible = false
	elif Firelevel.fire == 6:
		rotation = lerp_angle(rotation, deg_to_rad(-180), turnspd)
		if rotation >= deg_to_rad(Firelevel.fire * -29.8):
			$"dial/7r".visible = true
		$"dial/6r".visible = false
	elif Firelevel.fire == 7:
		rotation = lerp_angle(rotation, deg_to_rad(-210), turnspd)
		if rotation >= deg_to_rad(Firelevel.fire * -29.8):
			$"dial/8r".visible = true
		$"dial/7r".visible = false
	elif Firelevel.fire == 8:
		rotation = lerp_angle(rotation, deg_to_rad(-240), turnspd)
		if rotation >= deg_to_rad(Firelevel.fire * -29.8):
			$"dial/9r".visible = true
		$"dial/8r".visible = false
	elif Firelevel.fire == 9:
		rotation = lerp_angle(rotation, deg_to_rad(-270), turnspd)
		if rotation >= deg_to_rad(Firelevel.fire * -29.8):
			$"dial/10r".visible = true
		$"dial/9r".visible = false
	elif Firelevel.fire == 10:
		$"dial/1r".visible = true
		$"dial/2r".visible = true
		$"dial/3r".visible = true
		$"dial/4r".visible = true
		$"dial/5r".visible = true
		$"dial/6r".visible = true
		$"dial/7r".visible = true
		$"dial/8r".visible = true
		$"dial/9r".visible = true
		$"dial/10r".visible = true
		$"dial/11".visible = true
		rotation = lerp_angle(rotation, deg_to_rad(-315), turnspd)
	elif Firelevel.fire == 11:
		rotation = lerp_angle(rotation, deg_to_rad(-330), turnspd)
		await get_tree().create_timer(1).timeout
		if diaslsahekd == false:
			$dial.shake()
			$dial.play("dead")
			diaslsahekd = true
		if get_tree():
			await get_tree().create_timer(1).timeout
			rotation -= 0.075 
			global_position = lerp(global_position, Vector2(global_position.x, 6000), 0.0002 + speedup)
			speedup += 0.00075
		
		
		
		
		
		
		
		
		
		
		
		
		
