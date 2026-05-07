extends CharacterBody2D


const SPEED = 20000.0
var a=true
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	

	var input_dir := Vector2(
		 Input.get_axis("ui_left", "ui_right"),
		 Input.get_axis("ui_up", "ui_down"),
	)
	
	if input_dir != Vector2.ZERO:
		velocity = input_dir.normalized()*SPEED*delta
	else:
		velocity = velocity.move_toward(Vector2.ZERO,SPEED)
	if Input.is_action_pressed("ui_accept"):
		a=false
	else:
		a=true
	if a==false:
		scale=Vector2(0.5,0.5)
	else:
		scale=Vector2(2,2)
	move_and_slide()
