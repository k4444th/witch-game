extends TextureButton

# TextBubble variables
var padding := 20

# Export variables
@export var sectionId: Items.ItemType
@export var sectionName: String

# Nodes (onready)
@onready var labelNode := $TextBackground/Label
@onready var textBackgroundNode := $TextBackground

# Signals
signal sectionSelected(sectionId: int)

func _ready() -> void:
	textBackgroundNode.visible = false
	labelNode.text = sectionName
	setTextBubbleWidth()

func setTextBubbleWidth():
	labelNode.position.x = padding
	var textWidth = labelNode.get_minimum_size().x
	textBackgroundNode.size.x = textWidth + padding * 2
	textBackgroundNode.position.x = + 218 - textBackgroundNode.size.x / 2

func _on_pressed() -> void:
	sectionSelected.emit(sectionId)

func _on_mouse_entered() -> void:
	textBackgroundNode.visible = true

func _on_mouse_exited() -> void:
	textBackgroundNode.visible = false
