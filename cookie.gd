extends CharacterBody2D

var hurtframe = false
var SPEED = 300.0
var health = 5
var inv = 0
var movedr = false
var movedl = false
var movedu = false
var movedd = false
var dying = false
var small = false
var small_wait = 300



func _physics_process(delta):

	if !dying:
		if small_wait <= 400:
			small_wait += 1
			
		$CanvasLayer/Control/ProgressBar.value = small_wait
		if small_wait >= 400:
			if Input.is_action_pressed("x"):
				small = true
				$small_timer.start()
				small_wait = 0
			if Input.is_action_just_released("x"):
				small = false
				$small_timer.stop()
			if small:
				$Sprite2D.play("small")
				
			
		
		
		
		
		
		if hurtframe:
			$Sprite2D.play("hurt")
			await get_tree().create_timer(0.2).timeout
			hurtframe = false
			$Sprite2D.play("down")

		if Input.is_action_pressed("sprint"):
			SPEED = lerpf(SPEED, 600.0, 1)
			$Sprite2D.speed_scale = 2
		else:
			SPEED = lerpf(SPEED, 300.0, 1)
			$Sprite2D.speed_scale = 1
		if inv > 0:
			inv -= 1
		var direction = Input.get_vector("ui_left", "ui_right", "ui_up","ui_down")
		
		if direction == Vector2.ZERO:
			$Sprite2D.pause()
			$Sprite2D.frame = 0
	

		if hurtframe == false:
			if !small:
				if direction == Vector2(0, -1):
					$Sprite2D.play("up")
					$LightOccluder2D2.visible = false
					$LightOccluder2D.visible = true
				elif direction == Vector2(0, 1):
					$Sprite2D.play("down")
					$LightOccluder2D2.visible = false
					$LightOccluder2D.visible = true
				elif direction == Vector2(1, 0):
					$LightOccluder2D2.visible = true
					$LightOccluder2D.visible = false
					$Sprite2D.play("right")
				elif direction == Vector2(-1, 0):
					$LightOccluder2D2.visible = true
					$LightOccluder2D.visible = false
					$Sprite2D.play("left")
			else :
				$LightOccluder2D.visible = false
				$LightOccluder2D2.visible = false
		if direction:
			velocity = direction * SPEED
		else:
			velocity.x = lerp(velocity.x, 0.0, .15)
			velocity.y = lerp(velocity.y, 0.0, .15)
			
		if health == 2:
			$CPUParticles2D.emitting = true
		if health == 1:
			$CPUParticles2D2.emitting = true
	if dying == true:
		velocity = Vector2.ZERO
		if $Sprite2D.frame >= 20:
			Firelevel.fire = 0
			get_tree().reload_current_scene()
		
		

	$CanvasLayer/Control/AnimatedSprite2D.frame = health - 1
	move_and_slide()


func burn():
	if small == false:
		if inv <= 0:
			hurtframe = true
			get_parent().find_child("Camera2D").shake()
			$CanvasLayer/Control/AnimatedSprite2D.shake()
			health -= 1
			inv = 100
			modulate.g -= .2
			modulate.r -= .2
			modulate.b -= .25
			$ow.play()
			if Firelevel.fire == 10:
				health -= 1
				inv = 200
				modulate.g -= .2
				modulate.r -= .2
				modulate.b -= .25
			if health <= 0:
				modulate.g = 1
				modulate.r = 1
				modulate.b = 1
				$Sprite2D.play("death")
				dying = true




func heal():
	health += 1
	modulate.g += .2
	modulate.r += .2
	modulate.b += .25
	$wo.play()

func _on_small_timer_timeout():
	small = false
	inv = 50
	$Sprite2D.play("down")
	$small_timer.stop()


func _on_sprite_2d_frame_changed():
	var played = false
	if $Sprite2D.animation == "up" or $Sprite2D.animation == "down" or $Sprite2D.animation == "left" or $Sprite2D.animation == "right":
		if $Sprite2D.frame == 1 or $Sprite2D.frame == 3:
			if !played:
				$steo.pitch_scale = randf_range(0.7,1.3)
				$steo.play()
				played = true
		else:
			played = false
