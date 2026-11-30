extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$UI/TextureRect2.visible = false
	$AnimationPlayer.play("WelcomeAnimation")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	print(anim_name)
	if anim_name == "WelcomeAnimation":
		$AnimationPlayer.play("typing")
	elif anim_name == "typing":
		$AnimationPlayer.play("gameProgress")


func _on_computer_area_body_entered(body: Node2D) -> void:
	if body == $player:
		pass
