extends CanvasLayer

func change_scene(target: String) -> void:
	$AnimationPlayer.play_backwards("DISSOLVE")
	await $AnimationPlayer.animation_finished
	get_tree().change_scene_to_file(target)
	$AnimationPlayer.play("DISSOLVE")
	
func change_scene_no_fade_out(target: String) -> void:
	get_tree().change_scene_to_file(target)
	$AnimationPlayer.play("DISSOLVE")

func fade_to_black():
	$dissolveRect/RichTextLabel.visible = false
	$AnimationPlayer.play_backwards("DISSOLVE")

func fade_from_black():
	$AnimationPlayer.play("DISSOLVE")
	await $AnimationPlayer.animation_finished
	$dissolveRect/RichTextLabel.visible = true
	
