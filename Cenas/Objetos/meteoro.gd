extends CharacterBody2D
var tj_x=null
var tj_y=null
func _ready() -> void:
	tj_x = get_viewport_rect().size.x
	tj_y = get_viewport_rect().size.y
	position.x=tj_x-10
	position.y=randf_range(0,tj_y)


func _process(delta: float) -> void:
	# 1. Define uma direção aleatória (X entre -500 e -1, Y como 0)
	# Nota: randf_range aqui faria o objeto "tremer" loucamente pois muda a cada frame
	var direcao = Vector2(randf_range(-100, -1), 0).normalized()
	
	# 2. Define a velocidade (multiplicando a direção pela velocidade desejada)
	velocity = direcao * 300 # 300 é uma velocidade razoável
	
	# 3. Move o objeto
	move_and_slide()
