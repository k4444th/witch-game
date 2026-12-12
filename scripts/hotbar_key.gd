extends TextureButton

# Item management
var currentItem: Dictionary = {}

# Selection management
var selected: bool = false

# TextBubble variables
var padding := 20

# Export variables
@export var id: int

# Textures
@export var normalTexture := load("res://assets/inventory/grid.png")
@export var selectedTexture := load("res://assets/inventory/grid_selected.png")

# Nodes (onready)
@onready var itemNode := $Item
@onready var textBackgroundNode := $TextBackground
@onready var labelNode := $TextBackground/Label

# Signals
signal hotbarKeyPressed(id: int)

func _ready() -> void:
	setItem()
	textBackgroundNode.visible = false

func setItem():
	if Globals.hotbar["item" + str(id)].is_empty():
		itemNode.visible = false
		labelNode.text = ""
		currentItem = {}
		return
	
	currentItem = Globals.hotbar["item" + str(id)]
	itemNode.texture = load(currentItem.texture)
	labelNode.text = currentItem.name
	
	labelNode.position.x = padding
	var textWidth = labelNode.get_minimum_size().x
	textBackgroundNode.size.x = textWidth + padding * 2
	textBackgroundNode.position.x = - textBackgroundNode.size.x / 2 + texture_normal.get_size().x / 2
	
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
	hotbarKeyPressed.emit(id)

func _on_mouse_entered() -> void:
	if labelNode.text != "":
		textBackgroundNode.visible = true

func _on_mouse_exited() -> void:
	textBackgroundNode.visible = false
