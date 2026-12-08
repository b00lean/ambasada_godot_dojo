extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../level1"/Hrac/CharacterBody3D.set_spawn($".")


# Called every frame. 'deglta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
