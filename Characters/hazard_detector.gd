extends Area2D

signal do_damage
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if(has_overlapping_areas()):
		emit_signal("do_damage")
