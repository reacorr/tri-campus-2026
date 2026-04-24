extends Area2D

@export var accessory_to_give : PackedScene

func _ready():
	print("Pickup spawned at: ", global_position)

func _on_body_entered(body):
	if body.has_method("equip_accessory"):
		if accessory_to_give:
			body.equip_accessory(accessory_to_give)
			queue_free()
		else:
			print("You forgot to assign an accessory in the Inspector")
