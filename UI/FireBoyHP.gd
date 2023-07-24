extends Control

var icon_size = 16

func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func on_player_hp_changed(new_hp):
	if new_hp > 0:
		$Icons.set_size(Vector2(16, new_hp * icon_size))
	else:
		$Icons.hide()
