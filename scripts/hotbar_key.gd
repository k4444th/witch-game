extends TextureButton

# Item management
var currentItem: Dictionary = {}

# Export variables
@export var id: int

# Nodes (onready)
@onready var itemNode := $Item
@onready var labelNode := $Label

# Signals
signal hotbarKeyPressed(id: int)

func _ready() -> void:
	setItem()
	labelNode.visible = false

func setItem():
	if Globals.hotbar["item" + str(id)].is_empty():
		itemNode.visible = false
		labelNode.text = ""
		currentItem = {}
		return
	
	currentItem = Globals.hotbar["item" + str(id)]
	itemNode.texture = load(currentItem.texture)
	labelNode.text = currentItem.name
	
	var customScale = float(texture_normal.get_height()) / float(itemNode.texture.get_height()) * 0.7
	itemNode.scale = Vector2(customScale, customScale)
	
	itemNode.hframes = currentItem.textureFrames
	
	if currentItem.itemType == Items.ItemType.PLANT:
		itemNode.frame = currentItem.textureFrames - 1
	
	if currentItem.itemType == Items.ItemType.TOOL:
		itemNode.frame = 0

func _on_pressed() -> void:
	grab_focus()
	move_to_front()
	hotbarKeyPressed.emit(id)

func _on_button_down() -> void:
	move_to_front()

func _on_mouse_entered() -> void:
	labelNode.visible = true

func _on_mouse_exited() -> void:
	labelNode.visible = false
