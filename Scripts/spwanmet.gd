extends Node2D

# 1. Carregue a CENA (.tscn) e não o script (.gd)
@onready var met = preload("res://Cenas/Objetos/meteoro.tscn")
var temp=randf_range(4,10)

func _ready() -> void:
	spw()
func instanciar_meteoro() -> void:
	var i_met = met.instantiate()

	add_child(i_met)
func spw()->void:
	await get_tree().create_timer(temp).timeout
	instanciar_meteoro()
	temp=randf_range(0,3)
	spw()
