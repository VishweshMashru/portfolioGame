extends CharacterBody2D


const SPEED = 5000

func _physics_process(delta: float) -> void:
	var direction = Vector2(0,0)
	
	if Input.is_action_pressed("move_down"):
		direction = Vector2(0, 1)
		$AnimatedSprite2D.play("run_down")
	elif Input.is_action_pressed("move_up"):
		direction = Vector2(0,-1)
		$AnimatedSprite2D.play("run_up")
	elif Input.is_action_pressed("move_right"):
		direction = Vector2(1,0)
		$AnimatedSprite2D.play("run_right")
	elif Input.is_action_pressed("move_left"):
		direction = Vector2(-1,0)
		$AnimatedSprite2D.play("run_left")
	else:
		$AnimatedSprite2D.play("idle")
	
	velocity = direction * SPEED * delta
	move_and_slide()
