extends Sprite2D

func _process(_delta: float) -> void:
	global_position = get_global_mouse_position()

func setItem(item: Dictionary):
	texture = load(item.texture)
	
	var customScale = 75.0 / float(texture.get_height())
	scale = Vector2(customScale, customScale)
	
	hframes = item.textureFrames
	
	if item.itemType == Items.ItemType.PLANT:
		frame = item.textureFrames - 1
	
	if item.itemType == Items.ItemType.TOOL:
		frame = 0
