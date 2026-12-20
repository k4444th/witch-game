extends TextureButton

# Export variables
@export var id: int

# Selection management
var selected: bool = false

# Item management
var currentItem: Dictionary = {}

# Drag logic
var dragging := false

# Textures
@export var normalTexture := load("res://assets/inventory/grid.png")
@export var selectedTexture := load("res://assets/inventory/grid_selected.png")

# Nodes (onready)
@onready var itemNode := $Item

# Signals
signal inventorySlotPressed(id: int)

func setItem(newItem):
	if newItem.is_empty():
		itemNode.visible = false
		currentItem = {}
		return
	
	currentItem = newItem
	itemNode.texture = load(currentItem.texture)
	
	var customScale = float(texture_normal.get_height()) / float(itemNode.texture.get_height()) * 0.7
	itemNode.scale = Vector2(customScale, customScale)
	
	itemNode.hframes = currentItem.textureFrames
	
	if currentItem.itemType == Items.ItemType.PLANT:
		itemNode.frame = currentItem.textureFrames - 1
	
	if currentItem.itemType == Items.ItemType.TOOL:
		itemNode.frame = 0

func setSelected(value: bool):
	selected = value
	updateTexture()

func updateTexture():
	if selected:
		texture_normal = selectedTexture
		z_index = 10
	else:
		texture_normal = normalTexture
		z_index = 1

func _on_pressed() -> void:
	inventorySlotPressed.emit(id)

func _on_button_down() -> void:
	dragging = true
	print("hi")

func _on_button_up() -> void:
	dragging = false
	print("hu")
